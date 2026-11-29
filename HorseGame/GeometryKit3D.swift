import SceneKit
import UIKit

/// Dense loft / ribbon helpers for organic Ride and Rescue–graceful silhouettes.
/// Builds real subdivided SCNGeometry — not runtime box/capsule stacks for primary volumes.
enum GeometryKit3D {
    struct Station {
        var x: Float
        var cy: Float
        var rx: Float
        var ry: Float
        var sag: Float = 0
    }

    /// Dense closed loft along +X with belly sag, smooth normals, optional end caps.
    static func loft(
        _ stations: [Station],
        radial: Int = 48,
        material: SCNMaterial,
        capEnds: Bool = true
    ) -> SCNGeometry {
        var positions: [Float] = []
        var normals: [Float] = []
        var colors: [Float] = []
        var indices: [Int32] = []
        let R = radial
        positions.reserveCapacity(stations.count * R * 3)

        for s in stations {
            for r in 0..<R {
                let a = Float(r) / Float(R) * (.pi * 2)
                let ca = cos(a)
                let sa = sin(a)
                let sagY = s.sag * max(0, -sa)
                let py = s.cy + sa * s.ry - sagY
                let pz = ca * s.rx
                positions.append(contentsOf: [s.x, py, pz])
                var nx: Float = 0
                var ny = sa / max(0.001, s.ry)
                var nz = ca / max(0.001, s.rx)
                let len = max(0.001, sqrt(nx * nx + ny * ny + nz * nz))
                nx /= len; ny /= len; nz /= len
                normals.append(contentsOf: [nx, ny, nz])
                // Soft AO-like underside darken via vertex color
                let shade = 0.78 + 0.22 * max(0, sa)
                colors.append(contentsOf: [shade, shade * 0.98, shade * 0.95, 1])
            }
        }

        for si in 1..<stations.count {
            let prev = Int32((si - 1) * R)
            let curr = Int32(si * R)
            for r in 0..<R {
                let r2 = Int32((r + 1) % R)
                let a = prev + Int32(r)
                let b = prev + r2
                let c = curr + Int32(r)
                let d = curr + r2
                indices.append(contentsOf: [a, b, c, b, d, c])
            }
        }

        if capEnds, let first = stations.first, let last = stations.last {
            let startCenter = Int32(positions.count / 3)
            positions.append(contentsOf: [first.x, first.cy, 0])
            normals.append(contentsOf: [-1, 0, 0])
            colors.append(contentsOf: [0.9, 0.88, 0.86, 1])
            for r in 0..<R {
                let r2 = Int32((r + 1) % R)
                indices.append(contentsOf: [startCenter, Int32(r), r2])
            }
            let endCenter = Int32(positions.count / 3)
            let base = Int32((stations.count - 1) * R)
            positions.append(contentsOf: [last.x, last.cy, 0])
            normals.append(contentsOf: [1, 0, 0])
            colors.append(contentsOf: [0.9, 0.88, 0.86, 1])
            for r in 0..<R {
                let r2 = Int32((r + 1) % R)
                indices.append(contentsOf: [endCenter, base + r2, base + Int32(r)])
            }
        }

        let vCount = positions.count / 3
        let posData = positions.withUnsafeBufferPointer { Data(buffer: $0) }
        let nrmData = normals.withUnsafeBufferPointer { Data(buffer: $0) }
        let colData = colors.withUnsafeBufferPointer { Data(buffer: $0) }
        let src = SCNGeometrySource(
            data: posData, semantic: .vertex, vectorCount: vCount,
            usesFloatComponents: true, componentsPerVector: 3,
            bytesPerComponent: MemoryLayout<Float>.size, dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 3
        )
        let nrm = SCNGeometrySource(
            data: nrmData, semantic: .normal, vectorCount: vCount,
            usesFloatComponents: true, componentsPerVector: 3,
            bytesPerComponent: MemoryLayout<Float>.size, dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 3
        )
        let col = SCNGeometrySource(
            data: colData, semantic: .color, vectorCount: vCount,
            usesFloatComponents: true, componentsPerVector: 4,
            bytesPerComponent: MemoryLayout<Float>.size, dataOffset: 0,
            dataStride: MemoryLayout<Float>.size * 4
        )
        let elem = SCNGeometryElement(indices: indices, primitiveType: .triangles)
        let geo = SCNGeometry(sources: [src, nrm, col], elements: [elem])
        geo.firstMaterial = material
        geo.firstMaterial?.isDoubleSided = false
        return geo
    }

    static func densify(_ ctrl: [Station], count: Int) -> [Station] {
        guard ctrl.count >= 2, count > 2 else { return ctrl }
        var out: [Station] = []
        let x0 = ctrl.first!.x
        let x1 = ctrl.last!.x
        for j in 0..<count {
            let x = x0 + (x1 - x0) * Float(j) / Float(count - 1)
            out.append(sample(ctrl, at: x))
        }
        return out
    }

    private static func sample(_ tab: [Station], at x: Float) -> Station {
        var i = 0
        while i < tab.count - 2 && x < tab[i + 1].x { i += 1 }
        let a = tab[i]
        let b = tab[min(i + 1, tab.count - 1)]
        let pa = tab[max(0, i - 1)]
        let pb = tab[min(tab.count - 1, i + 2)]
        let h = a.x - b.x
        guard abs(h) > 1e-5 else { return a }
        let t = (a.x - x) / h
        let t2 = t * t
        let t3 = t2 * t
        func herm(_ col: (Station) -> Float) -> Float {
            let ma = ((col(b) - col(pa)) / (pa.x - b.x)) * h
            let mb = ((col(pb) - col(a)) / (a.x - pb.x)) * h
            return (2 * t3 - 3 * t2 + 1) * col(a)
                + (t3 - 2 * t2 + t) * ma
                + (-2 * t3 + 3 * t2) * col(b)
                + (t3 - t2) * mb
        }
        return Station(
            x: x,
            cy: herm(\.cy),
            rx: max(0.008, herm(\.rx)),
            ry: max(0.012, herm(\.ry)),
            sag: max(0, herm(\.sag))
        )
    }

    /// Soft capsule only for secondary bits (socks, fingers) — not primary horse body.
    static func softCapsule(radius: CGFloat, height: CGFloat, material: SCNMaterial) -> SCNNode {
        let geo = SCNCapsule(capRadius: radius, height: height)
        let n = SCNNode(geometry: geo)
        n.geometry?.firstMaterial = material
        n.castsShadow = true
        return n
    }

    /// Chunky charming HT rock — rounded ellipsoid, never cuboid Minecraft block.
    static func chunkyRock(
        radius: CGFloat = 0.45,
        squashY: Float = 0.62,
        stretchZ: Float = 1.15,
        material: SCNMaterial = Materials3D.rock
    ) -> SCNNode {
        let sphere = SCNSphere(radius: radius)
        sphere.segmentCount = 28
        let n = SCNNode(geometry: sphere)
        n.geometry?.firstMaterial = material
        n.scale = SCNVector3(1.05, squashY, stretchZ)
        n.castsShadow = true
        n.name = "htRock"
        return n
    }

    /// Soft foliage puff cluster — charming HT bush volume (not egg-capsule prototype).
    static func foliagePuff(
        radius: CGFloat = 0.55,
        material: SCNMaterial = Materials3D.foliage()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htFoliagePuff"
        let offsets: [(Float, Float, Float, Float)] = [
            (0, 0, 0, 1.0),
            (0.35, 0.08, 0.12, 0.72),
            (-0.28, 0.05, -0.18, 0.68),
            (0.1, 0.22, -0.22, 0.55),
            (-0.12, 0.18, 0.26, 0.58),
        ]
        for (ox, oy, oz, s) in offsets {
            let ball = SCNNode(geometry: SCNSphere(radius: radius * CGFloat(s)))
            (ball.geometry as? SCNSphere)?.segmentCount = 24
            ball.geometry?.firstMaterial = material
            ball.position = SCNVector3(ox * Float(radius), oy * Float(radius), oz * Float(radius))
            ball.castsShadow = true
            root.addChildNode(ball)
        }
        return root
    }

    /// Graceful Ride-and-Rescue limb segment — tapered loft, not chunky doll capsule.
    static func gracefulLimb(
        length: Float,
        radiusTop: Float,
        radiusBot: Float,
        material: SCNMaterial
    ) -> SCNNode {
        let stations: [Station] = [
            .init(x: 0, cy: 0, rx: radiusTop, ry: radiusTop),
            .init(x: length * 0.35, cy: 0, rx: (radiusTop + radiusBot) * 0.55, ry: (radiusTop + radiusBot) * 0.55),
            .init(x: length * 0.7, cy: 0, rx: (radiusTop + radiusBot) * 0.45, ry: (radiusTop + radiusBot) * 0.45),
            .init(x: length, cy: 0, rx: radiusBot, ry: radiusBot),
        ]
        let dense = densify(stations, count: 16)
        let geo = loft(dense, radial: 20, material: material, capEnds: true)
        let n = SCNNode(geometry: geo)
        n.name = "gracefulLimb"
        n.castsShadow = true
        return n
    }

    /// Soft rolling hill mound — organic ellipsoid, never Minecraft block.
    static func hillMound(
        radius: CGFloat = 4.5,
        heightScale: Float = 0.38,
        material: SCNMaterial = Materials3D.foliage(RanchPalette.sage)
    ) -> SCNNode {
        let sphere = SCNSphere(radius: radius)
        sphere.segmentCount = 36
        let n = SCNNode(geometry: sphere)
        n.geometry?.firstMaterial = material
        n.scale = SCNVector3(1.35, heightScale, 1.15)
        n.name = "htHillMound"
        n.castsShadow = true
        return n
    }

    /// Soft white meadow flower tuft — HT charm accent.
    static func flowerTuft(scale: Float = 1) -> SCNNode {
        let root = SCNNode()
        root.name = "htFlowerTuft"
        let petalMat = Materials3D.matte(UIColor(red: 0.96, green: 0.96, blue: 0.94, alpha: 1), roughness: 0.95)
        let centerMat = Materials3D.matte(UIColor(red: 0.92, green: 0.78, blue: 0.28, alpha: 1), roughness: 0.9)
        let center = SCNNode(geometry: SCNSphere(radius: 0.028 * CGFloat(scale)))
        (center.geometry as? SCNSphere)?.segmentCount = 10
        center.geometry?.firstMaterial = centerMat
        center.position.y = 0.04 * scale
        root.addChildNode(center)
        for k in 0..<6 {
            let petal = SCNNode(geometry: SCNSphere(radius: 0.032 * CGFloat(scale)))
            (petal.geometry as? SCNSphere)?.segmentCount = 8
            petal.geometry?.firstMaterial = petalMat
            let a = Float(k) / 6 * .pi * 2
            petal.position = SCNVector3(cos(a) * 0.045 * scale, 0.035 * scale, sin(a) * 0.045 * scale)
            petal.scale = SCNVector3(1, 0.4, 1)
            root.addChildNode(petal)
        }
        return root
    }

    /// Hand-hewn three-rail fence bay — charming HT posts, not cuboid kit.
    static func fenceBay(
        width: Float = 2.4,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htFenceBay"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.06, height: 1.15, material: material)
            post.position = SCNVector3(xSign * width * 0.5, 0.55, 0)
            root.addChildNode(post)
        }
        for (i, y) in [0.35, 0.62, 0.88].enumerated() {
            let rail = SCNNode(geometry: SCNCapsule(capRadius: 0.045, height: CGFloat(width)))
            rail.geometry?.firstMaterial = material
            rail.eulerAngles.z = .pi / 2
            rail.position = SCNVector3(0, Float(y), 0)
            rail.castsShadow = true
            rail.name = "htFenceRail-\(i)"
            root.addChildNode(rail)
        }
        return root
    }

    /// Grass / mane / leaf ribbon card (double-sided plane).
    static func ribbonCard(width: CGFloat, height: CGFloat, material: SCNMaterial) -> SCNNode {
        let plane = SCNPlane(width: width, height: height)
        let n = SCNNode(geometry: plane)
        n.geometry?.firstMaterial = material
        n.geometry?.firstMaterial?.isDoubleSided = true
        n.castsShadow = true
        return n
    }

    /// Soft trough bowl — contained water vessel (never green ground).
    static func waterTrough(
        width: CGFloat = 1.4,
        material: SCNMaterial = Materials3D.wood(),
        water: SCNMaterial = Materials3D.water()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htWaterTrough"
        let bowl = SCNNode(geometry: SCNBox(width: width, height: 0.35, length: 0.55, chamferRadius: 0.06))
        bowl.geometry?.firstMaterial = material
        bowl.position.y = 0.18
        bowl.castsShadow = true
        root.addChildNode(bowl)
        let fill = SCNNode(geometry: SCNBox(width: width - 0.12, height: 0.08, length: 0.42, chamferRadius: 0.02))
        fill.geometry?.firstMaterial = water
        fill.position.y = 0.28
        fill.name = "htTroughFill"
        root.addChildNode(fill)
        return root
    }

    /// Soft hitch rail segment — two posts + crossbar.
    static func hitchRail(width: Float = 2.0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHitchRail"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.055, height: 1.2, material: material)
            post.position = SCNVector3(xSign * width * 0.5, 0.6, 0)
            root.addChildNode(post)
        }
        let bar = SCNNode(geometry: SCNCapsule(capRadius: 0.04, height: CGFloat(width)))
        bar.geometry?.firstMaterial = material
        bar.eulerAngles.z = .pi / 2
        bar.position = SCNVector3(0, 0.95, 0)
        bar.castsShadow = true
        root.addChildNode(bar)
        return root
    }

    /// Soft hay bale — rounded box with hay material.
    static func hayBale(material: SCNMaterial = Materials3D.hay()) -> SCNNode {
        let bale = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.5, chamferRadius: 0.08))
        bale.geometry?.firstMaterial = material
        bale.name = "htHayBale"
        bale.castsShadow = true
        return bale
    }

    /// Soft split-rail bay — alias with CGFloat width for look modules.
    static func splitRailBay(width: CGFloat = 2.4, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let bay = fenceBay(width: Float(width), material: material)
        bay.name = "htSplitRailBay"
        return bay
    }

    /// Soft fence post — rounded capsule, never cuboid Minecraft block.
    static func fencePost(
        height: CGFloat = 1.2,
        radius: CGFloat = 0.055,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let post = softCapsule(radius: radius, height: height, material: material)
        post.name = "htFencePost"
        post.position.y = Float(height) * 0.5
        return post
    }

    /// Soft horizontal rail bar along local X.
    static func softRailBar(
        length: CGFloat = 2.4,
        radius: CGFloat = 0.04,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let bar = SCNNode(geometry: SCNCapsule(capRadius: radius, height: length))
        bar.geometry?.firstMaterial = material
        bar.eulerAngles.z = .pi / 2
        bar.name = "htSoftRail"
        bar.castsShadow = true
        return bar
    }

    /// Soft ranch gate — two posts + diagonal brace + cross boards.
    static func ranchGate(width: CGFloat = 2.6, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRanchGate"
        let half = Float(width) * 0.5
        for xSign: Float in [-1, 1] {
            let post = fencePost(height: 1.45, material: material)
            post.position = SCNVector3(xSign * half, 0, 0)
            root.addChildNode(post)
        }
        for (i, y) in [0.35, 0.7, 1.05].enumerated() {
            let board = SCNNode(geometry: SCNBox(
                width: width - 0.15,
                height: 0.1,
                length: 0.06,
                chamferRadius: 0.02
            ))
            board.geometry?.firstMaterial = material
            board.position = SCNVector3(0, Float(y), 0)
            board.castsShadow = true
            board.name = "htGateBoard-\(i)"
            root.addChildNode(board)
        }
        let brace = SCNNode(geometry: SCNBox(width: width * 0.85, height: 0.08, length: 0.05, chamferRadius: 0.015))
        brace.geometry?.firstMaterial = material
        brace.eulerAngles.z = 0.45
        brace.position = SCNVector3(0, 0.7, 0.02)
        brace.castsShadow = true
        brace.name = "htGateBrace"
        root.addChildNode(brace)
        return root
    }










    static func scarecrowFigure(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScareFigure"
        let torso = SCNNode(geometry: SCNBox(width: 0.45, height: 0.7, length: 0.25, chamferRadius: 0.04))
        torso.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.95)
        torso.position.y = 1.2; torso.castsShadow = true; root.addChildNode(torso)
        let head = SCNNode(geometry: SCNSphere(radius: 0.18))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.9)
        head.position.y = 1.75; root.addChildNode(head); return root
    }
    static func scarecrowHat() -> SCNNode {
        let root = SCNNode(); root.name = "htScareHatGeo"
        let brim = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.04))
        brim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(brim)
        let crown = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.18))
        crown.geometry?.firstMaterial = brim.geometry?.firstMaterial; crown.position.y = 0.1; root.addChildNode(crown); return root
    }
    static func scarecrowCoat() -> SCNNode {
        let root = SCNNode(); root.name = "htScareCoatGeo"
        let coat = SCNNode(geometry: SCNBox(width: 0.55, height: 0.75, length: 0.3, chamferRadius: 0.04))
        coat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.45, alpha: 1), roughness: 0.95)
        coat.castsShadow = true; root.addChildNode(coat); return root
    }
    static func scarecrowArms(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScareArmsGeo"
        for x: Float in [-1, 1] {
            let arm = softCapsule(radius: 0.04, height: 0.9, material: material)
            arm.eulerAngles.z = x * 0.9; arm.position = SCNVector3(x * 0.4, 0, 0); root.addChildNode(arm)
        }
        return root
    }
    static func scarecrowPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScarePostGeo"
        let post = softCapsule(radius: 0.06, height: 2.0, material: material)
        post.position.y = 1.0; root.addChildNode(post); return root
    }
    static func scarecrowBaseMound() -> SCNNode {
        let root = SCNNode(); root.name = "htScareBaseGeo"
        let m = SCNNode(geometry: SCNSphere(radius: 0.35))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.97)
        m.scale = SCNVector3(1.2, 0.4, 1.2); m.position.y = 0.1; root.addChildNode(m); return root
    }
    static func scarecrowRibbon() -> SCNNode {
        let root = SCNNode(); root.name = "htScareRibbonGeo"
        let r = SCNNode(geometry: SCNPlane(width: 0.15, height: 0.5))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(r); return root
    }
    static func scarecrowAccentCrow(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrow-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.08))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.15, green: 0.15, blue: 0.18, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.3, 0.8, 0.9); body.position.y = 0.08; root.addChildNode(body); return root
    }
    static func scarecrowGardenSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScareSignGeo"
        let post = softCapsule(radius: 0.03, height: 0.8, material: material); post.position.y = 0.4; root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.04, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; board.position.y = 0.75; board.castsShadow = true; root.addChildNode(board); return root
    }
    static func scarecrowPumpkin() -> SCNNode {
        let root = SCNNode(); root.name = "htScarePumpkinGeo"
        let p = SCNNode(geometry: SCNSphere(radius: 0.2))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.15, alpha: 1), roughness: 0.9)
        p.scale = SCNVector3(1.1, 0.9, 1.1); p.position.y = 0.18; p.castsShadow = true; root.addChildNode(p); return root
    }
    static func scarecrowGloves() -> SCNNode {
        let root = SCNNode(); root.name = "htScareGlovesGeo"
        let g = SCNNode(geometry: SCNBox(width: 0.1, height: 0.08, length: 0.12, chamferRadius: 0.02))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(g); return root
    }
    static func scarecrowBoots() -> SCNNode {
        let root = SCNNode(); root.name = "htScareBootsGeo"
        for x: Float in [-0.12, 0.12] {
            let boot = SCNNode(geometry: SCNBox(width: 0.12, height: 0.15, length: 0.2, chamferRadius: 0.02))
            boot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.25, blue: 0.2, alpha: 1), roughness: 0.9)
            boot.position = SCNVector3(x, 0.08, 0.05); root.addChildNode(boot)
        }
        return root
    }

    static func compostBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCompostBinGeo"
        let bin = SCNNode(geometry: SCNBox(width: 1.2, height: 1.0, length: 1.0, chamferRadius: 0.04))
        bin.geometry?.firstMaterial = material; bin.position.y = 0.5; bin.castsShadow = true; root.addChildNode(bin)
        let fill = SCNNode(geometry: SCNBox(width: 1.0, height: 0.5, length: 0.8, chamferRadius: 0.03))
        fill.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.97)
        fill.position.y = 0.6; fill.name = "htCompostFill"; root.addChildNode(fill); return root
    }
    static func compostPile() -> SCNNode {
        let root = SCNNode(); root.name = "htCompostPileGeo"
        let mound = SCNNode(geometry: SCNSphere(radius: 0.5))
        mound.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.97)
        mound.scale = SCNVector3(1.3, 0.6, 1.2); mound.position.y = 0.25; mound.castsShadow = true; root.addChildNode(mound); return root
    }
    static func compostPitchfork(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchforkGeo"
        let handle = softCapsule(radius: 0.025, height: 1.2, material: material); handle.position.y = 0.6; root.addChildNode(handle)
        for i in 0..<4 {
            let tine = softCapsule(radius: 0.01, height: 0.25, material: Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35))
            tine.position = SCNVector3(Float(i) * 0.04 - 0.06, 1.25, 0); root.addChildNode(tine)
        }
        return root
    }
    static func compostLeafBag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLeafBag-\(index)"
        let bag = SCNNode(geometry: SCNSphere(radius: 0.22))
        bag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        bag.scale = SCNVector3(1, 1.3, 0.9); bag.position.y = 0.25; bag.castsShadow = true; root.addChildNode(bag); return root
    }
    static func compostThermometer() -> SCNNode {
        let root = SCNNode(); root.name = "htCompostThermoGeo"
        let stem = softCapsule(radius: 0.015, height: 0.5, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3))
        root.addChildNode(stem)
        let dial = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.03))
        dial.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 1), roughness: 0.5)
        dial.eulerAngles.x = .pi / 2; dial.position.y = 0.25; root.addChildNode(dial); return root
    }
    static func compostSiftingScreen(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSiftScreenGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.08, chamferRadius: 0.015))
        frame.geometry?.firstMaterial = material; frame.castsShadow = true; root.addChildNode(frame)
        let mesh = SCNNode(geometry: SCNPlane(width: 0.75, height: 0.55))
        let m = SCNMaterial(); m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 0.45)
        m.roughness.contents = NSNumber(value: 0.7); m.metalness.contents = NSNumber(value: 0.15)
        m.isDoubleSided = true; m.transparency = 0.5; mesh.geometry?.firstMaterial = m
        mesh.position.z = 0.05; root.addChildNode(mesh); return root
    }
    static func compostWormBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWormBinGeo"
        let bin = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.5, chamferRadius: 0.025))
        bin.geometry?.firstMaterial = material; bin.position.y = 0.2; bin.castsShadow = true; root.addChildNode(bin); return root
    }
    static func compostMulchHeap() -> SCNNode {
        let root = SCNNode(); root.name = "htMulchHeapGeo"
        let heap = SCNNode(geometry: SCNSphere(radius: 0.35))
        heap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.97)
        heap.scale = SCNVector3(1.2, 0.5, 1.1); heap.position.y = 0.15; root.addChildNode(heap); return root
    }
    static func compostBinLid(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCompostLidGeo"
        let lid = SCNNode(geometry: SCNBox(width: 1.25, height: 0.08, length: 1.05, chamferRadius: 0.02))
        lid.geometry?.firstMaterial = material; lid.eulerAngles.x = -0.2; lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func compostWorkGloves() -> SCNNode {
        let root = SCNNode(); root.name = "htCompostGlovesGeo"
        let g = SCNNode(geometry: SCNBox(width: 0.18, height: 0.06, length: 0.12, chamferRadius: 0.015))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(g); return root
    }

    static func expandBeehiveBox(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htExpandHive-\(index)"
        let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.45, length: 0.55, chamferRadius: 0.02))
        box.geometry?.firstMaterial = material; box.position.y = 0.35 + Float(index) * 0.05; box.castsShadow = true; root.addChildNode(box)
        let lid = SCNNode(geometry: SCNBox(width: 0.6, height: 0.08, length: 0.6, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.32, blue: 0.25, alpha: 1), roughness: 0.9)
        lid.position.y = 0.6 + Float(index) * 0.05; root.addChildNode(lid); return root
    }
    static func beeSmoker(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBeeSmokerGeo"
        let can = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.3))
        can.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.55, metalness: 0.3)
        can.position.y = 0.2; can.castsShadow = true; root.addChildNode(can)
        let spout = softCapsule(radius: 0.025, height: 0.25, material: can.geometry!.firstMaterial!)
        spout.eulerAngles.z = 0.5; spout.position = SCNVector3(0.12, 0.35, 0); root.addChildNode(spout)
        let bellows = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.15, chamferRadius: 0.02))
        bellows.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.9)
        bellows.position = SCNVector3(-0.15, 0.15, 0); root.addChildNode(bellows); return root
    }
    static func beeKeeperVeil(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBeeVeilGeo"
        let hat = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.12))
        hat.geometry?.firstMaterial = material; hat.position.y = 0.5; root.addChildNode(hat)
        let mesh = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.35))
        let m = SCNMaterial(); m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.85, green: 0.85, blue: 0.8, alpha: 0.4)
        m.transparency = 0.5; m.isDoubleSided = true; mesh.geometry?.firstMaterial = m
        mesh.position.y = 0.3; root.addChildNode(mesh); return root
    }
    static func honeyFrameRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHoneyFramesGeo"
        for i in 0..<5 {
            let frame = SCNNode(geometry: SCNBox(width: 0.35, height: 0.5, length: 0.04, chamferRadius: 0.008))
            frame.geometry?.firstMaterial = material
            frame.position = SCNVector3(Float(i) * 0.08, 0.35, 0); frame.castsShadow = true; root.addChildNode(frame)
        }
        return root
    }
    static func honeyExtractor(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htExtractorGeo"
        let drum = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.8))
        drum.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.45, metalness: 0.3)
        drum.position.y = 0.5; drum.castsShadow = true; root.addChildNode(drum)
        let crank = softCapsule(radius: 0.02, height: 0.3, material: material)
        crank.eulerAngles.z = .pi / 2; crank.position = SCNVector3(0.4, 0.9, 0); root.addChildNode(crank); return root
    }
    static func honeyJarShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHoneyJarsGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.22, chamferRadius: 0.01))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.14))
            jar.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.85, green: 0.65, blue: 0.2, alpha: 0.8), roughness: 0.25, metalness: 0.05)
            jar.position = SCNVector3(Float(i) * 0.15 - 0.22, 0.1, 0); root.addChildNode(jar)
        }
        return root
    }
    static func beeBrush(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBeeBrushGeo"
        let handle = softCapsule(radius: 0.015, height: 0.25, material: material); root.addChildNode(handle)
        let bristles = SCNNode(geometry: SCNBox(width: 0.08, height: 0.06, length: 0.04, chamferRadius: 0.005))
        bristles.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.65, blue: 0.5, alpha: 1), roughness: 0.95)
        bristles.position.y = 0.15; root.addChildNode(bristles); return root
    }
    static func queenCage() -> SCNNode {
        let root = SCNNode(); root.name = "htQueenCageGeo"
        let cage = SCNNode(geometry: SCNBox(width: 0.08, height: 0.05, length: 0.03, chamferRadius: 0.005))
        cage.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.6, alpha: 1), roughness: 0.85)
        root.addChildNode(cage); return root
    }
    static func beeWaterDish() -> SCNNode {
        let root = SCNNode(); root.name = "htBeeWaterGeo"
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.05))
        dish.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.5, blue: 0.48, alpha: 1), roughness: 0.8)
        dish.position.y = 0.03; root.addChildNode(dish)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.02))
        water.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.6), roughness: 0.2, metalness: 0.05)
        water.position.y = 0.05; root.addChildNode(water); return root
    }
    static func pollenTrap(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPollenTrapGeo"
        let trap = SCNNode(geometry: SCNBox(width: 0.4, height: 0.15, length: 0.2, chamferRadius: 0.015))
        trap.geometry?.firstMaterial = material; trap.castsShadow = true; root.addChildNode(trap); return root
    }
    static func hiveStandPlatform(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveStandGeo"
        let stand = SCNNode(geometry: SCNBox(width: 3.2, height: 0.12, length: 0.7, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = material; stand.position.y = 0.15; stand.castsShadow = true; root.addChildNode(stand)
        for x: Float in [-1.4, 1.4] {
            let leg = softCapsule(radius: 0.04, height: 0.3, material: material)
            leg.position = SCNVector3(x, 0.05, 0); root.addChildNode(leg)
        }
        return root
    }
    static func beeswaxBlock() -> SCNNode {
        let root = SCNNode(); root.name = "htWaxBlockGeo"
        let block = SCNNode(geometry: SCNBox(width: 0.2, height: 0.1, length: 0.15, chamferRadius: 0.015))
        block.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.8, blue: 0.4, alpha: 1), roughness: 0.85)
        block.position.y = 0.05; block.castsShadow = true; root.addChildNode(block); return root
    }

    static func rainBarrel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRainBarrelGeo"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 1.1))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 16
        barrel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.85)
        barrel.position.y = 0.7; barrel.castsShadow = true; root.addChildNode(barrel)
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.46, pipeRadius: 0.02))
        band.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3)
        band.position.y = 0.9; root.addChildNode(band); return root
    }
    static func rainDownspout() -> SCNNode {
        let root = SCNNode(); root.name = "htDownspoutGeo"
        let pipe = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.5))
        pipe.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3)
        pipe.castsShadow = true; root.addChildNode(pipe)
        let elbow = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.3))
        elbow.geometry?.firstMaterial = pipe.geometry?.firstMaterial
        elbow.eulerAngles.z = .pi / 2; elbow.position = SCNVector3(0.15, -0.7, 0); root.addChildNode(elbow); return root
    }
    static func rainBarrelSpigot() -> SCNNode {
        let root = SCNNode(); root.name = "htSpigotGeo"
        let spout = softCapsule(radius: 0.025, height: 0.2, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35))
        spout.eulerAngles.z = .pi / 2; root.addChildNode(spout)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        handle.geometry?.firstMaterial = spout.geometry?.firstMaterial; handle.position.x = 0.05; root.addChildNode(handle); return root
    }
    static func rainOverflowPipe() -> SCNNode {
        let root = SCNNode(); root.name = "htOverflowGeo"
        let pipe = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.4))
        pipe.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3)
        pipe.eulerAngles.z = .pi / 2; root.addChildNode(pipe); return root
    }
    static func rainBarrelScreen() -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelScreenGeo"
        let screen = SCNNode(geometry: SCNCylinder(radius: 0.42, height: 0.03))
        let m = SCNMaterial(); m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 0.5)
        m.roughness.contents = NSNumber(value: 0.7); m.metalness.contents = NSNumber(value: 0.2)
        m.transparency = 0.5; screen.geometry?.firstMaterial = m; root.addChildNode(screen); return root
    }
    static func rainDiverter() -> SCNNode {
        let root = SCNNode(); root.name = "htDiverterGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.2, height: 0.25, length: 0.15, chamferRadius: 0.02))
        box.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.55, metalness: 0.3)
        box.castsShadow = true; root.addChildNode(box); return root
    }
    static func rainBarrelStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelStandGeo"
        let stand = SCNNode(geometry: SCNBox(width: 0.9, height: 0.2, length: 0.9, chamferRadius: 0.03))
        stand.geometry?.firstMaterial = material; stand.position.y = 0.1; stand.castsShadow = true; root.addChildNode(stand); return root
    }
    static func rainBarrelHose() -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelHoseGeo"
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.025))
        hose.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.9)
        hose.eulerAngles.x = .pi / 2; root.addChildNode(hose); return root
    }
    static func rainWaterGauge() -> SCNNode {
        let root = SCNNode(); root.name = "htWaterGaugeGeo"
        let tube = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.7))
        tube.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.8, blue: 0.85, alpha: 0.6), roughness: 0.25, metalness: 0.05)
        tube.position.y = 0.35; root.addChildNode(tube); return root
    }
    static func rainMosquitoDunk() -> SCNNode {
        let root = SCNNode(); root.name = "htMosquitoDunkGeo"
        let dunk = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.03))
        dunk.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.6, alpha: 1), roughness: 0.9)
        root.addChildNode(dunk); return root
    }


    static func gardenTrellis(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrellisGeo"
        for x: Float in [-0.7, 0.7] {
            let post = softCapsule(radius: 0.05, height: 2.2, material: material)
            post.position = SCNVector3(x, 1.1, 0); root.addChildNode(post)
        }
        for i in 0..<6 {
            let rail = softCapsule(radius: 0.025, height: 1.5, material: material)
            rail.eulerAngles.z = .pi / 2; rail.position = SCNVector3(0, Float(i) * 0.35 + 0.4, 0); root.addChildNode(rail)
        }
        for i in 0..<5 {
            let upright = softCapsule(radius: 0.02, height: 2.0, material: material)
            upright.position = SCNVector3(Float(i) * 0.3 - 0.6, 1.0, 0); root.addChildNode(upright)
        }
        return root
    }
    static func trellisVine(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htVine-\(index)"
        for i in 0..<4 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.08))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.95)
            leaf.position = SCNVector3(0, Float(i) * 0.35, Float(i % 2) * 0.05); root.addChildNode(leaf)
        }
        return root
    }
    static func trellisRoseBloom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRose-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.07))
        bloom.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.85, green: 0.3, blue: 0.4, alpha: 1), UIColor(red: 0.9, green: 0.55, blue: 0.6, alpha: 1), UIColor(red: 0.95, green: 0.85, blue: 0.9, alpha: 1)][index % 3], roughness: 0.85)
        root.addChildNode(bloom); return root
    }
    static func trellisArchTop(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrellisArchGeo"
        let arch = SCNNode(geometry: SCNTorus(ringRadius: 0.75, pipeRadius: 0.05))
        arch.geometry?.firstMaterial = material; arch.eulerAngles.x = .pi / 2; arch.scale = SCNVector3(1, 0.5, 1)
        arch.castsShadow = true; root.addChildNode(arch); return root
    }
    static func trellisBasePlanter(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrellisPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.4))
        pot.geometry?.firstMaterial = material; pot.position.y = 0.2; pot.castsShadow = true; root.addChildNode(pot)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.15))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.8, green: 0.4, blue: 0.5, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.5; root.addChildNode(bloom); return root
    }
    static func trellisSupportStake(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrellisStakeGeo"
        let stake = softCapsule(radius: 0.03, height: 1.5, material: material); stake.position.y = 0.75; root.addChildNode(stake); return root
    }
    static func trellisTwineCoil() -> SCNNode {
        let root = SCNNode(); root.name = "htTrellisTwineGeo"
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.03))
        coil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.6, blue: 0.4, alpha: 1), roughness: 0.95)
        coil.eulerAngles.x = .pi / 2; root.addChildNode(coil); return root
    }
    static func trellisMulchBed() -> SCNNode {
        let root = SCNNode(); root.name = "htTrellisMulchGeo"
        let bed = SCNNode(geometry: SCNBox(width: 1.8, height: 0.06, length: 0.5, chamferRadius: 0.02))
        bed.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.97)
        root.addChildNode(bed); return root
    }

    static func pottingShedShell(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPottingShedGeo"
        let body = SCNNode(geometry: SCNBox(width: 2.5, height: 2.0, length: 2.0, chamferRadius: 0.05))
        body.geometry?.firstMaterial = material; body.position.y = 1.0; body.castsShadow = true; root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 2.8, height: 0.12, length: 2.3, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.9)
        roof.position.y = 2.15; roof.eulerAngles.x = 0.08; root.addChildNode(roof); return root
    }
    static func pottingClayPot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htClayPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.1 + Double(index % 3) * 0.03), height: 0.2))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95)
        pot.position.y = 0.1; pot.castsShadow = true; root.addChildNode(pot); return root
    }
    static func pottingSoilBag() -> SCNNode {
        let root = SCNNode(); root.name = "htSoilBagGeo"
        let bag = SCNNode(geometry: SCNBox(width: 0.5, height: 0.6, length: 0.25, chamferRadius: 0.03))
        bag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.95)
        bag.position.y = 0.3; bag.castsShadow = true; root.addChildNode(bag); return root
    }
    static func seedFlatTray(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSeedFlat-\(index)"
        let tray = SCNNode(geometry: SCNBox(width: 0.4, height: 0.06, length: 0.25, chamferRadius: 0.01))
        tray.geometry?.firstMaterial = material; tray.castsShadow = true; root.addChildNode(tray)
        for i in 0..<4 {
            let soil = SCNNode(geometry: SCNBox(width: 0.08, height: 0.03, length: 0.08, chamferRadius: 0.005))
            soil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.28, blue: 0.2, alpha: 1), roughness: 0.97)
            soil.position = SCNVector3(Float(i) * 0.09 - 0.13, 0.05, 0); root.addChildNode(soil)
        }
        return root
    }
    static func pottingToolShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPottingShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.3, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        for i in 0..<3 {
            let tool = softCapsule(radius: 0.015, height: 0.3, material: material)
            tool.position = SCNVector3(Float(i) * 0.25 - 0.25, 0.1, 0); root.addChildNode(tool)
        }
        return root
    }
    static func pottingShedWindow() -> SCNNode {
        let root = SCNNode(); root.name = "htShedWindowGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.7, height: 0.5, length: 0.06, chamferRadius: 0.01))
        frame.geometry?.firstMaterial = Materials3D.wood(); frame.castsShadow = true; root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.6, height: 0.4, length: 0.02, chamferRadius: 0.005))
        glass.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 0.4), roughness: 0.15, metalness: 0.05)
        glass.position.z = 0.03; root.addChildNode(glass); return root
    }
    static func pottingTrowel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrowelGeo"
        let handle = softCapsule(radius: 0.015, height: 0.2, material: material); root.addChildNode(handle)
        let blade = SCNNode(geometry: SCNBox(width: 0.08, height: 0.02, length: 0.12, chamferRadius: 0.008))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        blade.position.y = 0.15; root.addChildNode(blade); return root
    }
    static func pottingLabelStakes(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLabelStakesGeo"
        for i in 0..<4 {
            let stake = softCapsule(radius: 0.01, height: 0.2, material: material)
            stake.position = SCNVector3(Float(i) * 0.08, 0.1, 0); root.addChildNode(stake)
        }
        return root
    }
    static func pottingFloorMat() -> SCNNode {
        let root = SCNNode(); root.name = "htPottingMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.3, alpha: 1), roughness: 0.97)
        root.addChildNode(mat); return root
    }

    static func dryStoneWall() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneWallGeo"
        for row in 0..<4 {
            for col in 0..<8 {
                let stone = SCNNode(geometry: SCNBox(
                    width: CGFloat(0.55 + Double((row + col) % 3) * 0.08),
                    height: 0.22, length: CGFloat(0.35 + Double(col % 2) * 0.1), chamferRadius: 0.03))
                stone.geometry?.firstMaterial = Materials3D.matte(
                    UIColor(red: 0.5 + CGFloat((row + col) % 3) * 0.05, green: 0.48, blue: 0.42, alpha: 1),
                    roughness: 0.92, map: TextureFactory3D.stonePavers)
                stone.position = SCNVector3(Float(col) * 0.6 - 2.1, Float(row) * 0.22 + 0.12, 0)
                stone.castsShadow = true; stone.name = "htWallStone-\(row)-\(col)"; root.addChildNode(stone)
            }
        }
        return root
    }
    static func wallCapstone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCap-\(index)"
        let cap = SCNNode(geometry: SCNBox(width: 0.65, height: 0.12, length: 0.4, chamferRadius: 0.025))
        cap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        cap.castsShadow = true; root.addChildNode(cap); return root
    }
    static func wallMossPatch(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWallMoss-\(index)"
        let moss = SCNNode(geometry: SCNSphere(radius: CGFloat(0.1 + Double(index % 2) * 0.04)))
        moss.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.97)
        moss.scale = SCNVector3(1.4, 0.3, 0.8); root.addChildNode(moss); return root
    }
    static func looseWallStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLooseStone-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.3, height: 0.15, length: 0.25, chamferRadius: 0.03))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        s.position.y = 0.08; s.eulerAngles.y = Float(index) * 0.4; s.castsShadow = true; root.addChildNode(s); return root
    }
    static func wallStileSteps() -> SCNNode {
        let root = SCNNode(); root.name = "htStileGeo"
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: 0.5, height: 0.12, length: 0.3, chamferRadius: 0.02))
            step.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            step.position = SCNVector3(0, Float(i) * 0.25 + 0.1, Float(i) * -0.25); step.castsShadow = true; root.addChildNode(step)
        }
        return root
    }
    static func wallIvyCascade() -> SCNNode {
        let root = SCNNode(); root.name = "htWallIvyGeo"
        for i in 0..<6 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.06))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.48, blue: 0.28, alpha: 1), roughness: 0.95)
            leaf.position = SCNVector3(Float(i % 3) * 0.1 - 0.1, Float(i / 3) * -0.25, 0); root.addChildNode(leaf)
        }
        return root
    }
    static func wallLichenPatch() -> SCNNode {
        let root = SCNNode(); root.name = "htLichenGeo"
        let l = SCNNode(geometry: SCNSphere(radius: 0.08))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.6, blue: 0.35, alpha: 1), roughness: 0.97)
        l.scale = SCNVector3(1.5, 0.25, 1.0); root.addChildNode(l); return root
    }
    static func wallEndPier() -> SCNNode {
        let root = SCNNode(); root.name = "htWallPierGeo"
        let pier = SCNNode(geometry: SCNBox(width: 0.45, height: 1.1, length: 0.45, chamferRadius: 0.04))
        pier.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        pier.position.y = 0.55; pier.castsShadow = true; root.addChildNode(pier); return root
    }
    static func wallSheepGap() -> SCNNode {
        let root = SCNNode(); root.name = "htWallGapGeo"
        // visual gap marker - low step through
        let sill = SCNNode(geometry: SCNBox(width: 0.8, height: 0.15, length: 0.4, chamferRadius: 0.02))
        sill.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        sill.position.y = 0.08; root.addChildNode(sill); return root
    }
    static func wallBesidePath() -> SCNNode {
        let root = SCNNode(); root.name = "htWallPathGeo"
        for i in 0..<5 {
            let stone = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
            stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            stone.position = SCNVector3(Float(i) * 0.5 - 1.0, 0, 0); root.addChildNode(stone)
        }
        return root
    }
    static func wallBoundaryMarker(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWallMarkerGeo"
        let post = softCapsule(radius: 0.04, height: 1.0, material: material); post.position.y = 0.5; root.addChildNode(post); return root
    }

    static func gardenGateArch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGateArchGeo"
        for x: Float in [-0.7, 0.7] {
            let post = softCapsule(radius: 0.07, height: 2.4, material: material)
            post.position = SCNVector3(x, 1.2, 0); root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNBox(width: 1.6, height: 0.15, length: 0.2, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = material; beam.position.y = 2.4; beam.castsShadow = true; root.addChildNode(beam)
        let arch = SCNNode(geometry: SCNTorus(ringRadius: 0.7, pipeRadius: 0.06))
        arch.geometry?.firstMaterial = material; arch.eulerAngles.x = .pi / 2; arch.scale = SCNVector3(1, 0.4, 1)
        arch.position.y = 2.5; root.addChildNode(arch); return root
    }
    static func gardenArchGate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htArchGateGeo"
        let gate = SCNNode(geometry: SCNBox(width: 1.1, height: 1.5, length: 0.08, chamferRadius: 0.015))
        gate.geometry?.firstMaterial = material; gate.position.y = 0.75; gate.castsShadow = true; root.addChildNode(gate)
        for i in 0..<4 {
            let bar = SCNNode(geometry: SCNBox(width: 1.0, height: 0.05, length: 0.04, chamferRadius: 0.008))
            bar.geometry?.firstMaterial = material; bar.position.y = Float(i) * 0.35 + 0.3; root.addChildNode(bar)
        }
        return root
    }
    static func gateHingeSet() -> SCNNode {
        let root = SCNNode(); root.name = "htGateHingesGeo"
        for i in 0..<3 {
            let h = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 0.05, chamferRadius: 0.01))
            h.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3)
            h.position.y = Float(i) * 0.4; root.addChildNode(h)
        }
        return root
    }
    static func gateLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htGateLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.15, height: 0.06, length: 0.04, chamferRadius: 0.008))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3)
        root.addChildNode(latch); return root
    }
    static func gateThresholdStone() -> SCNNode {
        let root = SCNNode(); root.name = "htThreshGeo"
        let stone = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 0.5, chamferRadius: 0.02))
        stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(stone); return root
    }
    static func gateArchPosts(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htArchPostsGeo"
        for x: Float in [-0.85, 0.85] {
            let base = SCNNode(geometry: SCNBox(width: 0.3, height: 0.25, length: 0.3, chamferRadius: 0.03))
            base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            base.position = SCNVector3(x, 0.12, 0); root.addChildNode(base)
        }
        return root
    }
    static func gateSeasonWreath() -> SCNNode {
        let root = SCNNode(); root.name = "htGateWreathGeo"
        let wreath = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.06))
        wreath.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9)
        wreath.castsShadow = true; root.addChildNode(wreath); return root
    }
    static func gateApproachPath() -> SCNNode {
        let root = SCNNode(); root.name = "htGatePathGeo"
        for i in 0..<4 {
            let stone = SCNNode(geometry: SCNBox(width: 0.5, height: 0.04, length: 0.4, chamferRadius: 0.015))
            stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            stone.position = SCNVector3(0, 0, Float(i) * -0.45); root.addChildNode(stone)
        }
        return root
    }
    static func gatePullBell() -> SCNNode {
        let root = SCNNode(); root.name = "htGateBellGeo"
        let bell = SCNNode(geometry: SCNSphere(radius: 0.08))
        bell.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.25, alpha: 1), roughness: 0.4, metalness: 0.4)
        bell.scale = SCNVector3(1, 1.2, 1); root.addChildNode(bell)
        let pull = softCapsule(radius: 0.01, height: 0.3, material: Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.9))
        pull.position.y = -0.2; root.addChildNode(pull); return root
    }

    static func picnicBlanket() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicBlanketGeo"
        let b = SCNNode(geometry: SCNBox(width: 2.2, height: 0.04, length: 1.8, chamferRadius: 0.02))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.35, alpha: 1), roughness: 0.95)
        b.name = "htBlanket"; root.addChildNode(b); return root
    }
    static func picnicBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicBasketGeo"
        let basket = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.35, chamferRadius: 0.03))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.18; basket.castsShadow = true; root.addChildNode(basket)
        let lid = SCNNode(geometry: SCNBox(width: 0.52, height: 0.06, length: 0.37, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; lid.position.y = 0.38; root.addChildNode(lid); return root
    }
    static func picnicPlate(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPlate-\(index)"
        let plate = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.02))
        plate.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.93, blue: 0.88, alpha: 1), roughness: 0.7)
        plate.position.y = 0.01; root.addChildNode(plate); return root
    }
    static func picnicJug() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicJugGeo"
        let jug = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.28))
        jug.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.75), roughness: 0.25, metalness: 0.05)
        jug.position.y = 0.14; jug.castsShadow = true; root.addChildNode(jug); return root
    }
    static func picnicCushion(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCushion-\(index)"
        let c = SCNNode(geometry: SCNBox(width: 0.4, height: 0.1, length: 0.4, chamferRadius: 0.04))
        c.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1) : UIColor(red: 0.7, green: 0.6, blue: 0.4, alpha: 1), roughness: 0.95)
        c.position.y = 0.05; root.addChildNode(c); return root
    }
    static func picnicFruitBowl(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFruitBowlGeo"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.08))
        bowl.geometry?.firstMaterial = material; bowl.position.y = 0.04; root.addChildNode(bowl)
        for i in 0..<3 {
            let f = SCNNode(geometry: SCNSphere(radius: 0.04))
            f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.8)
            f.position = SCNVector3(Float(i) * 0.06 - 0.06, 0.1, 0); root.addChildNode(f)
        }
        return root
    }
    static func picnicUmbrella(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicUmbrellaGeo"
        let pole = softCapsule(radius: 0.03, height: 2.0, material: material); pole.position.y = 1.0; root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.0, height: 0.3))
        canopy.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.55, alpha: 1), roughness: 0.85)
        canopy.position.y = 2.0; canopy.castsShadow = true; root.addChildNode(canopy); return root
    }
    static func picnicLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.15, height: 0.22, length: 0.15, chamferRadius: 0.02))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.15; body.castsShadow = true; root.addChildNode(body); return root
    }
    static func picnicCooler() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicCoolerGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.4, chamferRadius: 0.03))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.65, alpha: 1), roughness: 0.6)
        c.position.y = 0.18; c.castsShadow = true; root.addChildNode(c); return root
    }
    static func picnicCutleryRoll(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCutleryGeo"
        let roll = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.25))
        roll.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1), roughness: 0.9)
        roll.eulerAngles.z = .pi / 2; root.addChildNode(roll); return root
    }
    static func picnicBreadBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBreadBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.35, height: 0.03, length: 0.25, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; root.addChildNode(board)
        let loaf = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.12, chamferRadius: 0.02))
        loaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.8, green: 0.65, blue: 0.4, alpha: 1), roughness: 0.95)
        loaf.position.y = 0.06; root.addChildNode(loaf); return root
    }
    static func picnicWineGlass(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWineGlass-\(index)"
        let bowl = SCNNode(geometry: SCNSphere(radius: 0.05))
        bowl.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.8, green: 0.85, blue: 0.9, alpha: 0.5), roughness: 0.2, metalness: 0.05)
        bowl.position.y = 0.12; root.addChildNode(bowl)
        let stem = softCapsule(radius: 0.01, height: 0.1, material: bowl.geometry!.firstMaterial!)
        stem.position.y = 0.05; root.addChildNode(stem); return root
    }

    static func birdBathBasin() -> SCNNode {
        let root = SCNNode(); root.name = "htBirdBathBasinGeo"
        let basin = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.12))
        basin.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 1), roughness: 0.85, map: TextureFactory3D.stonePavers)
        basin.position.y = 0.95; basin.castsShadow = true; root.addChildNode(basin)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.65), roughness: 0.15, metalness: 0.05)
        water.position.y = 0.98; water.name = "htBathWater"; root.addChildNode(water); return root
    }
    static func birdBathPedestal(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBathPedestalGeo"
        let ped = softCapsule(radius: 0.12, height: 0.9, material: Materials3D.matte(UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers))
        ped.position.y = 0.45; root.addChildNode(ped); return root
    }
    static func birdBathRipples() -> SCNNode {
        let root = SCNNode(); root.name = "htBathRipplesGeo"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.01))
        r.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.8, blue: 0.9, alpha: 0.4), roughness: 0.2, metalness: 0.05)
        root.addChildNode(r); return root
    }
    static func birdBathPerch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBathPerchGeo"
        let perch = softCapsule(radius: 0.02, height: 0.35, material: material)
        perch.eulerAngles.z = .pi / 2; root.addChildNode(perch); return root
    }
    static func birdSeedTray(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSeedTrayGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.25, chamferRadius: 0.015))
        tray.geometry?.firstMaterial = material; tray.position.y = 0.4; tray.castsShadow = true; root.addChildNode(tray)
        let post = softCapsule(radius: 0.03, height: 0.4, material: material); post.position.y = 0.2; root.addChildNode(post)
        return root
    }
    static func suetCage() -> SCNNode {
        let root = SCNNode(); root.name = "htSuetCageGeo"
        let cage = SCNNode(geometry: SCNBox(width: 0.15, height: 0.2, length: 0.15, chamferRadius: 0.01))
        cage.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.55, metalness: 0.3)
        cage.castsShadow = true; root.addChildNode(cage); return root
    }
    static func gardenNestBox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htNestBoxGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.3, height: 0.35, length: 0.25, chamferRadius: 0.02))
        box.geometry?.firstMaterial = material; box.position.y = 1.2; box.castsShadow = true; root.addChildNode(box)
        let hole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.05))
        hole.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.15, green: 0.12, blue: 0.1, alpha: 1), roughness: 0.9)
        hole.eulerAngles.x = .pi / 2; hole.position = SCNVector3(0, 1.25, 0.13); root.addChildNode(hole)
        let post = softCapsule(radius: 0.04, height: 1.2, material: material); post.position.y = 0.6; root.addChildNode(post)
        return root
    }
    static func birdBathMossRing() -> SCNNode {
        let root = SCNNode(); root.name = "htBathMossGeo"
        let moss = SCNNode(geometry: SCNTorus(ringRadius: 0.5, pipeRadius: 0.06))
        moss.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.97)
        root.addChildNode(moss); return root
    }
    static func birdFeatherAccent() -> SCNNode {
        let root = SCNNode(); root.name = "htFeatherGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.08, height: 0.01, length: 0.03, chamferRadius: 0.005))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.7, blue: 0.75, alpha: 1), roughness: 0.9)
        root.addChildNode(f); return root
    }
    static func birdBathDripper() -> SCNNode {
        let root = SCNNode(); root.name = "htDripperGeo"
        let drip = softCapsule(radius: 0.015, height: 0.3, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3))
        root.addChildNode(drip); return root
    }
    static func birdBathSteppingStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepStone-\(index)"
        let s = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.15 + Double(index % 2) * 0.04), height: 0.05))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func birdBathFern() -> SCNNode {
        let root = SCNNode(); root.name = "htBathFernGeo"
        for i in 0..<5 {
            let leaf = SCNNode(geometry: SCNPlane(width: 0.15, height: 0.35))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.95)
            leaf.position = SCNVector3(Float(i) * 0.05 - 0.1, 0.2, 0); leaf.eulerAngles.z = Float(i - 2) * 0.2
            root.addChildNode(leaf)
        }
        return root
    }

    static func gardenSundial() -> SCNNode {
        let root = SCNNode(); root.name = "htSundialGeo"
        let dial = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.06))
        dial.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.65, blue: 0.5, alpha: 1), roughness: 0.45, metalness: 0.25)
        dial.position.y = 0.55; dial.castsShadow = true; dial.name = "htDialFace"; root.addChildNode(dial); return root
    }
    static func sundialGnomon() -> SCNNode {
        let root = SCNNode(); root.name = "htGnomonGeo"
        let g = SCNNode(geometry: SCNBox(width: 0.04, height: 0.35, length: 0.08, chamferRadius: 0.01))
        g.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.5, metalness: 0.3)
        g.eulerAngles.x = -0.4; g.castsShadow = true; root.addChildNode(g); return root
    }
    static func sundialPlinth() -> SCNNode {
        let root = SCNNode(); root.name = "htPlinthGeo"
        let plinth = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.5))
        plinth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        plinth.position.y = 0.25; plinth.castsShadow = true; root.addChildNode(plinth); return root
    }
    static func sundialHourMarks() -> SCNNode {
        let root = SCNNode(); root.name = "htHourMarksGeo"
        for i in 0..<12 {
            let m = SCNNode(geometry: SCNBox(width: 0.02, height: 0.01, length: 0.06, chamferRadius: 0.002))
            m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.28, blue: 0.25, alpha: 1), roughness: 0.8)
            let a = Float(i) / 12 * .pi * 2
            m.position = SCNVector3(cos(a) * 0.32, 0, sin(a) * 0.32); m.eulerAngles.y = -a
            root.addChildNode(m)
        }
        return root
    }
    static func sundialCompassRose() -> SCNNode {
        let root = SCNNode(); root.name = "htCompassRoseGeo"
        let rose = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.03))
        rose.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(rose); return root
    }
    static func sundialGardenBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDialBenchGeo"
        let seat = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.4, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.45; seat.castsShadow = true; root.addChildNode(seat)
        for x: Float in [-0.4, 0.4] {
            let leg = softCapsule(radius: 0.035, height: 0.45, material: material)
            leg.position = SCNVector3(x, 0.22, 0); root.addChildNode(leg)
        }
        return root
    }
    static func sundialSoftShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htDialShadowGeo"
        let sh = SCNNode(geometry: SCNPlane(width: 0.5, height: 0.15))
        sh.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.3, alpha: 0.3), roughness: 1.0)
        sh.eulerAngles.x = -.pi / 2; root.addChildNode(sh); return root
    }
    static func sundialPlaque(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDialPlaqueGeo"
        let pl = SCNNode(geometry: SCNBox(width: 0.3, height: 0.12, length: 0.04, chamferRadius: 0.01))
        pl.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.65, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.5, metalness: 0.2)
        pl.castsShadow = true; root.addChildNode(pl); return root
    }
    static func sundialStoneRing() -> SCNNode {
        let root = SCNNode(); root.name = "htDialRingGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.7, pipeRadius: 0.08))
        ring.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(ring); return root
    }
    static func sundialApproachPath() -> SCNNode {
        let root = SCNNode(); root.name = "htDialPathGeo"
        for i in 0..<4 {
            let stone = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
            stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            stone.position = SCNVector3(0, 0, Float(i) * -0.35); root.addChildNode(stone)
        }
        return root
    }
    static func sundialEdgePlanter(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDialPlanter-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.3))
        pot.geometry?.firstMaterial = material; pot.position.y = 0.15; pot.castsShadow = true; root.addChildNode(pot)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.12))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.4; root.addChildNode(bloom); return root
    }
    static func sundialAccentBird() -> SCNNode {
        let root = SCNNode(); root.name = "htDialBirdGeo"
        let body = SCNNode(geometry: SCNSphere(radius: 0.06))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.4, blue: 0.45, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.8, 0.7); root.addChildNode(body); return root
    }

    static func herbGardenBed(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbBed-\(index)"
        let bed = SCNNode(geometry: SCNBox(width: 1.2, height: 0.25, length: 0.9, chamferRadius: 0.03))
        bed.geometry?.firstMaterial = material; bed.position.y = 0.12; bed.castsShadow = true; root.addChildNode(bed)
        let soil = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.7, chamferRadius: 0.02))
        soil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.28, blue: 0.2, alpha: 1), roughness: 0.97)
        soil.position.y = 0.28; root.addChildNode(soil); return root
    }
    static func herbLabelStake(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbLabel-\(index)"
        let stake = softCapsule(radius: 0.015, height: 0.35, material: material); stake.position.y = 0.18; root.addChildNode(stake)
        let tag = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.01, chamferRadius: 0.002))
        tag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.88, blue: 0.75, alpha: 1), roughness: 0.9)
        tag.position.y = 0.35; root.addChildNode(tag); return root
    }
    static func herbThymeClump() -> SCNNode {
        let root = SCNNode(); root.name = "htThymeGeo"
        for i in 0..<6 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.06))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.95)
            leaf.position = SCNVector3(Float(i % 3) * 0.08 - 0.08, 0.35, Float(i / 3) * 0.08); root.addChildNode(leaf)
        }
        return root
    }
    static func herbBasilClump() -> SCNNode {
        let root = SCNNode(); root.name = "htBasilGeo"
        for i in 0..<5 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.07))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
            leaf.position = SCNVector3(Float(i % 3) * 0.1 - 0.1, 0.4, Float(i / 3) * 0.1); root.addChildNode(leaf)
        }
        return root
    }
    static func herbRosemaryBush() -> SCNNode {
        let root = SCNNode(); root.name = "htRosemaryGeo"
        for i in 0..<8 {
            let sprig = softCapsule(radius: 0.015, height: 0.4, material: Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.35, alpha: 1), roughness: 0.95))
            sprig.position = SCNVector3(Float(i % 4) * 0.06 - 0.09, 0.4, Float(i / 4) * 0.06); root.addChildNode(sprig)
        }
        return root
    }
    static func herbLavenderRow() -> SCNNode {
        let root = SCNNode(); root.name = "htLavenderGeo"
        for i in 0..<5 {
            let spike = softCapsule(radius: 0.02, height: 0.35, material: Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.7, alpha: 1), roughness: 0.9))
            spike.position = SCNVector3(Float(i) * 0.12 - 0.24, 0.4, 0); root.addChildNode(spike)
        }
        return root
    }
    static func herbDryingRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbDryGeo"
        for i in 0..<3 {
            let bar = softCapsule(radius: 0.02, height: 0.8, material: material)
            bar.eulerAngles.z = .pi / 2; bar.position = SCNVector3(0, Float(i) * 0.25 + 0.8, 0); root.addChildNode(bar)
        }
        for x: Float in [-0.35, 0.35] {
            let post = softCapsule(radius: 0.03, height: 1.3, material: material); post.position = SCNVector3(x, 0.65, 0); root.addChildNode(post)
        }
        return root
    }
    static func herbMortarPestle() -> SCNNode {
        let root = SCNNode(); root.name = "htMortarGeo"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.1))
        bowl.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1), roughness: 0.9)
        bowl.position.y = 0.05; bowl.castsShadow = true; root.addChildNode(bowl)
        let pestle = softCapsule(radius: 0.02, height: 0.2, material: bowl.geometry!.firstMaterial!)
        pestle.eulerAngles.z = 0.5; pestle.position = SCNVector3(0.08, 0.12, 0); root.addChildNode(pestle); return root
    }
    static func herbCuttingBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.35, height: 0.03, length: 0.25, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; board.castsShadow = true; root.addChildNode(board); return root
    }
    static func herbJarShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbJarsGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.2, chamferRadius: 0.01))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.12))
            jar.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.75, blue: 0.7, alpha: 0.7), roughness: 0.25, metalness: 0.05)
            jar.position = SCNVector3(Float(i) * 0.15 - 0.22, 0.1, 0); root.addChildNode(jar)
        }
        return root
    }
    static func herbGardenPath() -> SCNNode {
        let root = SCNNode(); root.name = "htHerbPathGeo"
        for i in 0..<3 {
            let stone = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.25, chamferRadius: 0.015))
            stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            stone.position = SCNVector3(0, 0, Float(i) * 0.4 - 0.4); root.addChildNode(stone)
        }
        return root
    }

    /// Soft ranch mailbox.
    static func ranchMailbox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMailboxGeo"
        let post = softCapsule(radius: 0.06, height: 1.2, material: material)
        post.position.y = 0.6; root.addChildNode(post)
        let box = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.7, chamferRadius: 0.04))
        box.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.35, green: 0.4, blue: 0.55, alpha: 1), roughness: 0.55, metalness: 0.25)
        box.position.y = 1.25; box.castsShadow = true; box.name = "htMailBox"; root.addChildNode(box)
        let door = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.04, chamferRadius: 0.015))
        door.geometry?.firstMaterial = box.geometry?.firstMaterial
        door.position = SCNVector3(0, 1.25, 0.38); root.addChildNode(door)
        return root
    }

    /// Soft mailbox flag.
    static func mailboxFlag() -> SCNNode {
        let root = SCNNode(); root.name = "htMailFlagGeo"
        let arm = softCapsule(radius: 0.015, height: 0.25, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3))
        arm.eulerAngles.z = .pi / 2; root.addChildNode(arm)
        let flag = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.02, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.25, blue: 0.2, alpha: 1), roughness: 0.8)
        flag.position.x = 0.15; flag.name = "htFlag"; root.addChildNode(flag)
        return root
    }

    /// Soft mail parcel.
    static func mailParcel(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htParcel-\(index)"
        let box = SCNNode(geometry: SCNBox(width: CGFloat(0.25 + Double(index % 2) * 0.1), height: 0.15, length: 0.2, chamferRadius: 0.015))
        box.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.45, alpha: 1), roughness: 0.95)
        box.position.y = 0.08; box.castsShadow = true; root.addChildNode(box)
        let twine = SCNNode(geometry: SCNBox(width: 0.02, height: 0.16, length: 0.22, chamferRadius: 0.002))
        twine.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9)
        twine.position.y = 0.08; root.addChildNode(twine)
        return root
    }

    /// Soft doorstep milk crate.
    static func doorstepMilkCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMilkCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.35, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.15; crate.castsShadow = true; root.addChildNode(crate)
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.25))
        bottle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.9, green: 0.92, blue: 0.95, alpha: 0.7), roughness: 0.2, metalness: 0.05)
        bottle.position.y = 0.35; root.addChildNode(bottle)
        return root
    }

    /// Soft mail notice board.
    static func mailNoticeBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htNoticeBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.6, height: 0.45, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material; board.castsShadow = true; root.addChildNode(board)
        let paper = SCNNode(geometry: SCNBox(width: 0.25, height: 0.3, length: 0.01, chamferRadius: 0.002))
        paper.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.93, blue: 0.85, alpha: 1), roughness: 0.9)
        paper.position.z = 0.04; root.addChildNode(paper)
        return root
    }

    /// Soft newspaper tube.
    static func newspaperTube() -> SCNNode {
        let root = SCNNode(); root.name = "htPaperTubeGeo"
        let tube = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.4))
        tube.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1), roughness: 0.9)
        tube.eulerAngles.z = .pi / 2; tube.castsShadow = true; root.addChildNode(tube)
        return root
    }

    /// Soft stamp jar.
    static func stampJar() -> SCNNode {
        let root = SCNNode(); root.name = "htStampJarGeo"
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.12))
        jar.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.75, blue: 0.8, alpha: 0.7), roughness: 0.25, metalness: 0.05)
        jar.position.y = 0.06; jar.castsShadow = true; root.addChildNode(jar)
        return root
    }

    /// Soft mailbox letter slot.
    static func mailboxLetterSlot() -> SCNNode {
        let root = SCNNode(); root.name = "htLetterSlotGeo"
        let slot = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.06, chamferRadius: 0.008))
        slot.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1), roughness: 0.55, metalness: 0.3)
        slot.name = "htSlotMetal"; root.addChildNode(slot)
        return root
    }

    /// Soft mailbox post cap.
    static func mailboxPostCap(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPostCapGeo"
        let cap = SCNNode(geometry: SCNBox(width: 0.15, height: 0.06, length: 0.15, chamferRadius: 0.015))
        cap.geometry?.firstMaterial = material; cap.castsShadow = true; root.addChildNode(cap)
        return root
    }

    /// Soft mailbox address plate.
    static func mailboxAddressPlate() -> SCNNode {
        let root = SCNNode(); root.name = "htAddressPlateGeo"
        let plate = SCNNode(geometry: SCNBox(width: 0.25, height: 0.1, length: 0.03, chamferRadius: 0.008))
        plate.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.65, blue: 0.45, alpha: 1), roughness: 0.5, metalness: 0.2)
        plate.castsShadow = true; root.addChildNode(plate)
        return root
    }

    /// Soft welcome door mat.
    static func welcomeDoorMat() -> SCNNode {
        let root = SCNNode(); root.name = "htWelcomeMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 0.8, height: 0.03, length: 0.5, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.97)
        mat.name = "htMat"; root.addChildNode(mat)
        return root
    }

    /// Soft mailbox bird guard.
    static func mailboxBirdGuard() -> SCNNode {
        let root = SCNNode(); root.name = "htBirdGuardGeo"
        let spike = softCapsule(radius: 0.01, height: 0.2, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35))
        for i in 0..<5 {
            let s = spike.clone(); s.position = SCNVector3(Float(i) * 0.06 - 0.12, 0.1, 0); root.addChildNode(s)
        }
        return root
    }

    /// Soft school bell tower accent.
    static func schoolBellTower(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBellTowerGeo"
        let post = softCapsule(radius: 0.08, height: 2.5, material: material)
        post.position.y = 1.25; root.addChildNode(post)
        let bell = SCNNode(geometry: SCNSphere(radius: 0.2))
        bell.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.25, alpha: 1), roughness: 0.4, metalness: 0.45)
        bell.scale = SCNVector3(1, 1.2, 1); bell.position.y = 2.4; bell.name = "htBell"; bell.castsShadow = true; root.addChildNode(bell)
        let roof = SCNNode(geometry: SCNPyramid(width: 0.6, height: 0.35, length: 0.6))
        roof.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.32, blue: 0.25, alpha: 1), roughness: 0.9)
        roof.position.y = 2.8; root.addChildNode(roof)
        return root
    }

    /// Soft school desk.
    static func schoolDesk(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSchoolDesk-\(index)"
        let top = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.45, chamferRadius: 0.015))
        top.geometry?.firstMaterial = material; top.position.y = 0.7; top.castsShadow = true; root.addChildNode(top)
        for x: Float in [-0.25, 0.25] {
            let leg = softCapsule(radius: 0.03, height: 0.7, material: material)
            leg.position = SCNVector3(x, 0.35, 0); root.addChildNode(leg)
        }
        let seat = SCNNode(geometry: SCNBox(width: 0.4, height: 0.05, length: 0.3, chamferRadius: 0.01))
        seat.geometry?.firstMaterial = material; seat.position = SCNVector3(0, 0.4, -0.35); root.addChildNode(seat)
        return root
    }

    /// Soft school slate board.
    static func schoolSlateBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSlateBoardGeo"
        let frame = SCNNode(geometry: SCNBox(width: 1.4, height: 0.9, length: 0.08, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = material; frame.castsShadow = true; root.addChildNode(frame)
        let slate = SCNNode(geometry: SCNBox(width: 1.25, height: 0.75, length: 0.03, chamferRadius: 0.01))
        slate.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.28, blue: 0.22, alpha: 1), roughness: 0.95)
        slate.position.z = 0.04; root.addChildNode(slate)
        return root
    }

    /// Soft school globe.
    static func schoolGlobe(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGlobeGeo"
        let globe = SCNNode(geometry: SCNSphere(radius: 0.18))
        (globe.geometry as? SCNSphere)?.segmentCount = 16
        globe.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.65, alpha: 1), roughness: 0.7)
        globe.position.y = 0.25; globe.castsShadow = true; root.addChildNode(globe)
        let stand = softCapsule(radius: 0.025, height: 0.3, material: material)
        stand.position.y = 0.05; root.addChildNode(stand)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.04))
        base.geometry?.firstMaterial = material; root.addChildNode(base)
        return root
    }

    /// Soft lunch pail.
    static func lunchPail(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLunchPail-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.7, green: 0.3, blue: 0.25, alpha: 1),
            UIColor(red: 0.3, green: 0.45, blue: 0.6, alpha: 1),
            UIColor(red: 0.4, green: 0.55, blue: 0.35, alpha: 1),
            UIColor(red: 0.6, green: 0.5, blue: 0.3, alpha: 1),
        ]
        let pail = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.22))
        pail.geometry?.firstMaterial = Materials3D.satin(colors[index % 4], roughness: 0.45, metalness: 0.2)
        pail.position.y = 0.11; pail.castsShadow = true; root.addChildNode(pail)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.012))
        handle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.3)
        handle.position.y = 0.25; handle.eulerAngles.x = .pi / 2; root.addChildNode(handle)
        return root
    }

    /// Soft school flagpole.
    static func schoolFlagpole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagpoleGeo"
        let pole = softCapsule(radius: 0.04, height: 3.5, material: material)
        pole.position.y = 1.75; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNPlane(width: 0.6, height: 0.35))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.4, blue: 0.7, alpha: 1), roughness: 0.85)
        flag.position = SCNVector3(0.3, 3.2, 0); flag.name = "htFlagCloth"; root.addChildNode(flag)
        return root
    }

    /// Soft school book stack.
    static func schoolBookStack() -> SCNNode {
        let root = SCNNode(); root.name = "htBookStackGeo"
        let colors: [UIColor] = [
            UIColor(red: 0.55, green: 0.25, blue: 0.25, alpha: 1),
            UIColor(red: 0.25, green: 0.35, blue: 0.55, alpha: 1),
            UIColor(red: 0.35, green: 0.45, blue: 0.3, alpha: 1),
        ]
        for i in 0..<3 {
            let book = SCNNode(geometry: SCNBox(width: 0.22, height: 0.04, length: 0.16, chamferRadius: 0.005))
            book.geometry?.firstMaterial = Materials3D.matte(colors[i], roughness: 0.9)
            book.position.y = Float(i) * 0.05; book.eulerAngles.y = Float(i) * 0.1
            book.castsShadow = true; root.addChildNode(book)
        }
        return root
    }

    /// Soft school ink well.
    static func schoolInkWell() -> SCNNode {
        let root = SCNNode(); root.name = "htInkWellGeo"
        let well = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.06))
        well.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.3, green: 0.3, blue: 0.32, alpha: 1), roughness: 0.5, metalness: 0.3)
        well.position.y = 0.03; well.castsShadow = true; root.addChildNode(well)
        let ink = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.02))
        ink.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.1, green: 0.1, blue: 0.2, alpha: 1), roughness: 0.6)
        ink.position.y = 0.05; root.addChildNode(ink)
        return root
    }

    /// Soft school coat hooks.
    static func schoolCoatHooks(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCoatHooksGeo"
        let rail = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.08, chamferRadius: 0.015))
        rail.geometry?.firstMaterial = material; rail.castsShadow = true; root.addChildNode(rail)
        for i in 0..<4 {
            let hook = softCapsule(radius: 0.015, height: 0.12, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3))
            hook.eulerAngles.x = .pi / 3; hook.position = SCNVector3(Float(i) * 0.22 - 0.33, -0.08, 0.05)
            root.addChildNode(hook)
        }
        return root
    }

    /// Soft school play ball.
    static func schoolPlayBall() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayBallGeo"
        let ball = SCNNode(geometry: SCNSphere(radius: 0.12))
        ball.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.8)
        ball.position.y = 0.12; ball.castsShadow = true; root.addChildNode(ball)
        return root
    }

    /// Soft hopscotch grid.
    static func schoolHopscotch() -> SCNNode {
        let root = SCNNode(); root.name = "htHopscotchGeo"
        for i in 0..<6 {
            let square = SCNNode(geometry: SCNBox(width: 0.4, height: 0.02, length: 0.4, chamferRadius: 0.005))
            square.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.85, blue: 0.8, alpha: 0.7), roughness: 0.95)
            let row = i / 2; let col = i % 2
            if i == 5 { square.position = SCNVector3(0.2, 0.01, Float(row) * 0.45) }
            else { square.position = SCNVector3(Float(col) * 0.45, 0.01, Float(row) * 0.45) }
            root.addChildNode(square)
        }
        return root
    }

    /// Soft teacher desk.
    static func teacherDesk(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTeacherDeskGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.6, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material; top.position.y = 0.85; top.castsShadow = true; root.addChildNode(top)
        for x: Float in [-0.45, 0.45] {
            for z: Float in [-0.2, 0.2] {
                let leg = softCapsule(radius: 0.04, height: 0.85, material: material)
                leg.position = SCNVector3(x, 0.42, z); root.addChildNode(leg)
            }
        }
        return root
    }

    /// Soft firewood cord stack.
    static func firewoodCord(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCord-\(index)"
        for row in 0..<4 {
            for col in 0..<5 {
                let log = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.9))
                log.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.95)
                log.eulerAngles.z = .pi / 2
                log.position = SCNVector3(Float(col) * 0.05 - 0.1, Float(row) * 0.16 + 0.08, Float(col % 2) * 0.02)
                log.name = "htWoodLog-\(row)-\(col)"; log.castsShadow = true; root.addChildNode(log)
            }
        }
        return root
    }

    /// Soft firewood chop block.
    static func firewoodChopBlock(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChopBlockGeo"
        let block = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.5))
        block.geometry?.firstMaterial = material; block.position.y = 0.25; block.castsShadow = true; block.name = "htChopWood"; root.addChildNode(block)
        return root
    }

    /// Soft splitting maul.
    static func splittingMaul(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMaulGeo"
        let handle = softCapsule(radius: 0.025, height: 0.9, material: material)
        handle.position.y = 0.45; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.1, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1), roughness: 0.5, metalness: 0.4)
        head.position.y = 0.9; head.name = "htMaulHead"; root.addChildNode(head)
        return root
    }

    /// Soft kindling crib.
    static func kindlingCrib(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htKindlingCribGeo"
        let crib = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.5, chamferRadius: 0.025))
        crib.geometry?.firstMaterial = material; crib.position.y = 0.2; crib.castsShadow = true; root.addChildNode(crib)
        for i in 0..<6 {
            let stick = softCapsule(radius: 0.02, height: 0.5, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95))
            stick.eulerAngles.z = .pi / 2; stick.position = SCNVector3(0, 0.35 + Float(i) * 0.03, Float(i % 3) * 0.05 - 0.05)
            stick.name = "htKindling-\(i)"; root.addChildNode(stick)
        }
        return root
    }

    /// Soft firewood roof cover.
    static func firewoodRoofCover(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodCoverGeo"
        let roof = SCNNode(geometry: SCNBox(width: 4.5, height: 0.1, length: 1.5, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.9)
        roof.castsShadow = true; root.addChildNode(roof)
        for x: Float in [-2.0, 2.0] {
            let post = softCapsule(radius: 0.06, height: 1.4, material: material)
            post.position = SCNVector3(x, -0.7, 0); root.addChildNode(post)
        }
        return root
    }

    /// Soft firewood hand cart.
    static func firewoodHandCart(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodCartGeo"
        let bed = SCNNode(geometry: SCNBox(width: 1.0, height: 0.15, length: 0.6, chamferRadius: 0.02))
        bed.geometry?.firstMaterial = material; bed.position.y = 0.35; bed.castsShadow = true; root.addChildNode(bed)
        for x: Float in [-0.35, 0.35] {
            let wheel = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.06))
            wheel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.28, blue: 0.25, alpha: 1), roughness: 0.85)
            wheel.eulerAngles.z = .pi / 2; wheel.position = SCNVector3(x, 0.18, 0); root.addChildNode(wheel)
        }
        let load = SCNNode(geometry: SCNBox(width: 0.8, height: 0.3, length: 0.45, chamferRadius: 0.03))
        load.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.95)
        load.position.y = 0.6; load.name = "htCartWood"; root.addChildNode(load)
        return root
    }

    /// Soft bark chip pile.
    static func barkChipPile() -> SCNNode {
        let root = SCNNode(); root.name = "htBarkPileGeo"
        let mound = SCNNode(geometry: SCNSphere(radius: 0.3))
        (mound.geometry as? SCNSphere)?.segmentCount = 12
        mound.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.97)
        mound.scale = SCNVector3(1.3, 0.45, 1.1); mound.position.y = 0.12; mound.name = "htBark"; root.addChildNode(mound)
        return root
    }

    /// Soft splitting wedges.
    static func splittingWedges() -> SCNNode {
        let root = SCNNode(); root.name = "htWedgesGeo"
        for i in 0..<3 {
            let w = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.05, height: 0.15))
            w.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35)
            w.position = SCNVector3(Float(i) * 0.1 - 0.1, 0.08, 0); w.name = "htWedge-\(i)"; root.addChildNode(w)
        }
        return root
    }

    /// Soft cord measure stick.
    static func cordMeasureStick(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCordStickGeo"
        let stick = softCapsule(radius: 0.025, height: 1.2, material: material)
        stick.position.y = 0.6; stick.castsShadow = true; root.addChildNode(stick)
        return root
    }

    /// Soft firewood tarp roll.
    static func firewoodTarpRoll() -> SCNNode {
        let root = SCNNode(); root.name = "htTarpRollGeo"
        let roll = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 1.0))
        roll.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.35, alpha: 1), roughness: 0.9)
        roll.eulerAngles.z = .pi / 2; roll.position.y = 0.15; roll.castsShadow = true; root.addChildNode(roll)
        return root
    }

    /// Soft clothesline posts.
    static func clotheslinePosts(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLinePostsGeo"
        for x: Float in [-2.0, 2.0] {
            let post = softCapsule(radius: 0.06, height: 2.2, material: material)
            post.position = SCNVector3(x, 1.1, 0); root.addChildNode(post)
            let cross = softCapsule(radius: 0.03, height: 0.5, material: material)
            cross.eulerAngles.z = .pi / 2; cross.position = SCNVector3(x, 2.0, 0); root.addChildNode(cross)
        }
        return root
    }

    /// Soft clothes line wire.
    static func clothesLineWire() -> SCNNode {
        let root = SCNNode(); root.name = "htClothesLineGeo"
        let line = softCapsule(radius: 0.012, height: 4.0, material: Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.8))
        line.eulerAngles.z = .pi / 2; root.addChildNode(line)
        return root
    }

    /// Soft clothespin bag.
    static func clothespinBag(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPegBagGeo"
        let bag = SCNNode(geometry: SCNSphere(radius: 0.15))
        bag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.95)
        bag.scale = SCNVector3(1, 1.3, 0.9); bag.position.y = 0.18; bag.castsShadow = true; root.addChildNode(bag)
        return root
    }

    /// Soft laundry basket.
    static func laundryBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLaundryBasketGeo"
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.4))
        (basket.geometry as? SCNCylinder)?.radialSegmentCount = 14
        basket.geometry?.firstMaterial = material; basket.position.y = 0.2; basket.castsShadow = true; root.addChildNode(basket)
        let cloth = SCNNode(geometry: SCNBox(width: 0.4, height: 0.15, length: 0.35, chamferRadius: 0.03))
        cloth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.95, alpha: 1), roughness: 0.92)
        cloth.position.y = 0.45; cloth.name = "htLaundry"; root.addChildNode(cloth)
        return root
    }

    /// Soft washboard.
    static func washBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWashboardGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.4, height: 0.6, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material; board.castsShadow = true; root.addChildNode(board)
        for i in 0..<8 {
            let rib = SCNNode(geometry: SCNBox(width: 0.35, height: 0.02, length: 0.03, chamferRadius: 0.005))
            rib.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.3)
            rib.position = SCNVector3(0, Float(i) * 0.06 - 0.2, 0.04); root.addChildNode(rib)
        }
        return root
    }

    /// Soft hanging laundry sheet.
    static func hangingLaundry(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHangSheet-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.95, green: 0.95, blue: 0.98, alpha: 1),
            UIColor(red: 0.85, green: 0.9, blue: 0.95, alpha: 1),
            UIColor(red: 0.95, green: 0.9, blue: 0.85, alpha: 1),
        ]
        let sheet = SCNNode(geometry: SCNPlane(width: 0.9, height: 1.0))
        sheet.geometry?.firstMaterial = Materials3D.matte(colors[index % 3], roughness: 0.92)
        sheet.name = "htSheetCloth"; root.addChildNode(sheet)
        return root
    }

    /// Soft soap crate.
    static func soapCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSoapCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.3, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.12; crate.castsShadow = true; root.addChildNode(crate)
        let soap = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.08, chamferRadius: 0.01))
        soap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 1), roughness: 0.85)
        soap.position.y = 0.3; root.addChildNode(soap)
        return root
    }

    /// Soft clothesline prop pole.
    static func clotheslinePropPole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPropPoleGeo"
        let pole = softCapsule(radius: 0.035, height: 2.0, material: material)
        pole.position.y = 1.0; pole.eulerAngles.z = 0.15; pole.castsShadow = true; root.addChildNode(pole)
        return root
    }

    /// Soft clothes pegs on line.
    static func clothesPegsOnLine(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htClothesPegsGeo"
        for i in 0..<6 {
            let peg = SCNNode(geometry: SCNBox(width: 0.03, height: 0.08, length: 0.02, chamferRadius: 0.005))
            peg.geometry?.firstMaterial = material
            peg.position = SCNVector3(Float(i) * 0.6 - 1.5, 0, 0); peg.name = "htPeg-\(i)"; root.addChildNode(peg)
        }
        return root
    }

    /// Soft ironing board.
    static func ironingBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htIroningBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.06, length: 0.35, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.88, blue: 0.8, alpha: 1), roughness: 0.85)
        board.position.y = 0.85; board.castsShadow = true; root.addChildNode(board)
        for x: Float in [-0.4, 0.4] {
            let leg = softCapsule(radius: 0.03, height: 0.85, material: material)
            leg.position = SCNVector3(x, 0.42, 0); root.addChildNode(leg)
        }
        return root
    }

    /// Soft starch bottle.
    static func starchBottle() -> SCNNode {
        let root = SCNNode(); root.name = "htStarchBottleGeo"
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.2))
        bottle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 0.75), roughness: 0.25, metalness: 0.05)
        bottle.position.y = 0.1; bottle.castsShadow = true; root.addChildNode(bottle)
        return root
    }

    /// Soft folding drying rack.
    static func foldingDryingRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDryingRackGeo"
        for i in 0..<4 {
            let bar = softCapsule(radius: 0.02, height: 0.9, material: material)
            bar.eulerAngles.z = .pi / 2; bar.position = SCNVector3(0, Float(i) * 0.25 + 0.4, 0)
            root.addChildNode(bar)
        }
        for x: Float in [-0.4, 0.4] {
            let leg = softCapsule(radius: 0.03, height: 1.2, material: material)
            leg.position = SCNVector3(x, 0.6, 0); root.addChildNode(leg)
        }
        return root
    }

    /// Soft ranch tool rack.
    static func ranchToolRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htToolRackGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 0.1, length: 0.2, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material; board.position.y = 1.2; board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<5 {
            let handle = softCapsule(radius: 0.02, height: 0.7, material: Materials3D.wood(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1)))
            handle.position = SCNVector3(Float(i) * 0.25 - 0.5, 0.85, 0)
            let head = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.08, chamferRadius: 0.01))
            head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3)
            head.position = SCNVector3(Float(i) * 0.25 - 0.5, 0.5, 0)
            head.name = "htToolHead-\(i)"
            root.addChildNode(handle); root.addChildNode(head)
        }
        return root
    }

    /// Soft tool workbench.
    static func toolWorkbench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htToolBenchGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.6, height: 0.1, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material; top.position.y = 0.85; top.castsShadow = true
        root.addChildNode(top)
        for x: Float in [-0.65, 0.65] {
            for z: Float in [-0.25, 0.25] {
                let leg = softCapsule(radius: 0.04, height: 0.85, material: material)
                leg.position = SCNVector3(x, 0.42, z); root.addChildNode(leg)
            }
        }
        let vise = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.25, chamferRadius: 0.02))
        vise.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35)
        vise.position = SCNVector3(0.55, 0.98, 0); vise.name = "htViseMetal"; root.addChildNode(vise)
        return root
    }

    /// Soft oil can.
    static func oilCan(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOilCan-\(index)"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.2))
        body.geometry?.firstMaterial = Materials3D.satin(
            [UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1),
             UIColor(red: 0.4, green: 0.45, blue: 0.35, alpha: 1),
             UIColor(red: 0.5, green: 0.35, blue: 0.3, alpha: 1)][index % 3],
            roughness: 0.45, metalness: 0.25)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        let spout = softCapsule(radius: 0.015, height: 0.18, material: body.geometry!.firstMaterial!)
        spout.eulerAngles.z = 0.6; spout.position = SCNVector3(0.1, 0.2, 0); root.addChildNode(spout)
        return root
    }

    /// Soft tool pegboard.
    static func toolPegboard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPegboardGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.8, length: 0.06, chamferRadius: 0.01))
        board.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.65, blue: 0.5, alpha: 1), roughness: 0.9)
        board.castsShadow = true; root.addChildNode(board)
        for i in 0..<6 {
            let peg = softCapsule(radius: 0.012, height: 0.08, material: material)
            peg.eulerAngles.x = .pi / 2
            peg.position = SCNVector3(Float(i % 3) * 0.3 - 0.3, Float(i / 3) * 0.3 - 0.15, 0.06)
            root.addChildNode(peg)
        }
        return root
    }

    /// Soft ranch wheelbarrow.
    static func ranchWheelbarrow(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelbarrowGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.9, height: 0.25, length: 0.55, chamferRadius: 0.03))
        tray.geometry?.firstMaterial = material; tray.position = SCNVector3(0, 0.4, 0); tray.castsShadow = true
        root.addChildNode(tray)
        let wheel = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.08))
        wheel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.28, blue: 0.25, alpha: 1), roughness: 0.85)
        wheel.eulerAngles.z = .pi / 2; wheel.position = SCNVector3(0.55, 0.2, 0); root.addChildNode(wheel)
        let handle = softCapsule(radius: 0.025, height: 0.7, material: material)
        handle.eulerAngles.x = 0.4; handle.position = SCNVector3(-0.55, 0.55, 0.15); root.addChildNode(handle)
        let handle2 = softCapsule(radius: 0.025, height: 0.7, material: material)
        handle2.eulerAngles.x = 0.4; handle2.position = SCNVector3(-0.55, 0.55, -0.15); root.addChildNode(handle2)
        return root
    }

    /// Soft extension ladder.
    static func extensionLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htExtLadderGeo"
        for x: Float in [-0.22, 0.22] {
            let rail = softCapsule(radius: 0.035, height: 3.2, material: material)
            rail.position = SCNVector3(x, 1.6, 0); root.addChildNode(rail)
        }
        for i in 0..<10 {
            let rung = SCNNode(geometry: SCNBox(width: 0.5, height: 0.04, length: 0.05, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = material; rung.position.y = Float(i) * 0.3 + 0.3; root.addChildNode(rung)
        }
        return root
    }

    /// Soft sawhorse.
    static func toolSawHorse(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSawHorseGeo"
        let beam = SCNNode(geometry: SCNBox(width: 1.0, height: 0.1, length: 0.12, chamferRadius: 0.015))
        beam.geometry?.firstMaterial = material; beam.position.y = 0.7; beam.castsShadow = true; root.addChildNode(beam)
        for x: Float in [-0.35, 0.35] {
            for z: Float in [-1, 1] {
                let leg = softCapsule(radius: 0.035, height: 0.85, material: material)
                leg.position = SCNVector3(x, 0.35, Float(z) * 0.2)
                leg.eulerAngles.z = Float(z) * 0.25; root.addChildNode(leg)
            }
        }
        return root
    }

    /// Soft nail caddy.
    static func nailCaddy(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htNailCaddyGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.15, length: 0.25, chamferRadius: 0.015))
        box.geometry?.firstMaterial = material; box.castsShadow = true; root.addChildNode(box)
        let div = SCNNode(geometry: SCNBox(width: 0.02, height: 0.12, length: 0.22, chamferRadius: 0.005))
        div.geometry?.firstMaterial = material; root.addChildNode(div)
        return root
    }

    /// Soft paint can shelf.
    static func paintCanShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPaintShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 0.9, height: 0.07, length: 0.28, chamferRadius: 0.012))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.85, blue: 0.8, alpha: 1),
            UIColor(red: 0.3, green: 0.45, blue: 0.55, alpha: 1),
            UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1),
        ]
        for i in 0..<3 {
            let can = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.16))
            can.geometry?.firstMaterial = Materials3D.satin(colors[i], roughness: 0.4, metalness: 0.15)
            can.position = SCNVector3(Float(i) * 0.25 - 0.25, 0.12, 0)
            can.name = "htPaintCan-\(i)"; can.castsShadow = true; root.addChildNode(can)
        }
        return root
    }

    /// Soft twine spool.
    static func twineSpool(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTwineSpoolGeo"
        let spool = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.25))
        spool.geometry?.firstMaterial = material; spool.eulerAngles.z = .pi / 2; spool.position.y = 0.15
        spool.castsShadow = true; root.addChildNode(spool)
        let twine = SCNNode(geometry: SCNTorus(ringRadius: 0.14, pipeRadius: 0.04))
        twine.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.6, blue: 0.4, alpha: 1), roughness: 0.95)
        twine.eulerAngles.y = .pi / 2; twine.position.y = 0.15; root.addChildNode(twine)
        return root
    }

    /// Soft boot mud tray.
    static func bootMudTray(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBootTrayGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.4, chamferRadius: 0.015))
        tray.geometry?.firstMaterial = material; tray.position.y = 0.04; tray.castsShadow = true; root.addChildNode(tray)
        return root
    }

    /// Soft spare tool handles.
    static func spareToolHandles(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSpareHandlesGeo"
        for i in 0..<4 {
            let h = softCapsule(radius: 0.025, height: CGFloat(0.8 + Double(i % 2) * 0.2), material: material)
            h.position = SCNVector3(Float(i) * 0.08, 0.45, 0); h.eulerAngles.z = 0.1 * Float(i)
            root.addChildNode(h)
        }
        return root
    }

    /// Soft wagon wheel stand.
    static func wagonWheelStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelStandGeo"
        let stand = softCapsule(radius: 0.06, height: 1.4, material: material)
        stand.position.y = 0.7; root.addChildNode(stand)
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.55, pipeRadius: 0.05))
        wheel.geometry?.firstMaterial = material; wheel.eulerAngles.y = .pi / 2; wheel.position.y = 1.0
        wheel.name = "htWagonWheel"; wheel.castsShadow = true; root.addChildNode(wheel)
        for i in 0..<8 {
            let spoke = softCapsule(radius: 0.02, height: 0.55, material: material)
            let a = Float(i) / 8 * .pi * 2
            spoke.position = SCNVector3(0, 1.0 + sin(a) * 0.25, cos(a) * 0.25)
            spoke.eulerAngles.x = a; root.addChildNode(spoke)
        }
        return root
    }

    /// Soft wagon axle rack.
    static func wagonAxleRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htAxleRackGeo"
        for i in 0..<3 {
            let axle = softCapsule(radius: 0.04, height: 1.6, material: Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3))
            axle.eulerAngles.z = .pi / 2; axle.position = SCNVector3(0, 0.4 + Float(i) * 0.35, 0)
            axle.name = "htAxle-\(i)"; root.addChildNode(axle)
        }
        let post = softCapsule(radius: 0.05, height: 1.3, material: material)
        post.position = SCNVector3(-0.7, 0.65, 0); root.addChildNode(post)
        let post2 = softCapsule(radius: 0.05, height: 1.3, material: material)
        post2.position = SCNVector3(0.7, 0.65, 0); root.addChildNode(post2)
        return root
    }

    /// Soft wagon hub press.
    static func wagonHubPress(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHubPressGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.7, height: 0.2, length: 0.7, chamferRadius: 0.03))
        base.geometry?.firstMaterial = material; base.position.y = 0.1; base.castsShadow = true; root.addChildNode(base)
        let screw = softCapsule(radius: 0.04, height: 0.9, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35))
        screw.position.y = 0.7; screw.name = "htHubScrew"; root.addChildNode(screw)
        let plate = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.08))
        plate.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3)
        plate.position.y = 0.35; root.addChildNode(plate)
        return root
    }

    /// Soft spoke bundle.
    static func spokeBundle(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSpokeBundle-\(index)"
        for i in 0..<5 {
            let s = softCapsule(radius: 0.02, height: 0.9, material: material)
            s.position = SCNVector3(Float(i) * 0.03 - 0.06, 0.45, Float(i % 2) * 0.02)
            root.addChildNode(s)
        }
        let tie = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.012))
        tie.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        tie.position.y = 0.5; tie.eulerAngles.x = .pi / 2; root.addChildNode(tie)
        return root
    }

    /// Soft wagon tar pot.
    static func wagonTarPot() -> SCNNode {
        let root = SCNNode(); root.name = "htTarPotGeo"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.35))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.22, blue: 0.2, alpha: 1), roughness: 0.9)
        pot.position.y = 0.2; pot.castsShadow = true; root.addChildNode(pot)
        let tar = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.08))
        tar.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.12, green: 0.1, blue: 0.08, alpha: 1), roughness: 0.7)
        tar.position.y = 0.4; tar.name = "htTarFill"; root.addChildNode(tar)
        return root
    }

    /// Soft wagon rim clamp.
    static func wagonRimClamp() -> SCNNode {
        let root = SCNNode(); root.name = "htRimClampGeo"
        let clamp = SCNNode(geometry: SCNBox(width: 0.4, height: 0.1, length: 0.15, chamferRadius: 0.02))
        clamp.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3)
        clamp.name = "htClampMetal"; clamp.castsShadow = true; root.addChildNode(clamp)
        return root
    }

    /// Soft wagon lift jack.
    static func wagonLiftJack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWagonJackGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.4, height: 0.1, length: 0.3, chamferRadius: 0.015))
        base.geometry?.firstMaterial = material; base.position.y = 0.05; root.addChildNode(base)
        let post = softCapsule(radius: 0.04, height: 0.7, material: Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.3))
        post.position.y = 0.4; root.addChildNode(post)
        let crank = softCapsule(radius: 0.02, height: 0.35, material: material)
        crank.eulerAngles.z = .pi / 2; crank.position = SCNVector3(0.15, 0.55, 0); root.addChildNode(crank)
        return root
    }

    /// Soft wagon leather apron.
    static func wagonLeatherApron() -> SCNNode {
        let root = SCNNode(); root.name = "htWagonApronGeo"
        let apron = SCNNode(geometry: SCNPlane(width: 0.5, height: 0.7))
        apron.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.95)
        apron.name = "htApronLeather"; root.addChildNode(apron)
        return root
    }

    /// Soft felloe stack.
    static func felloeStack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFelloeStackGeo"
        for i in 0..<4 {
            let f = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.12, chamferRadius: 0.015))
            f.geometry?.firstMaterial = material; f.position.y = Float(i) * 0.1 + 0.05
            f.eulerAngles.y = Float(i) * 0.2; f.castsShadow = true; root.addChildNode(f)
        }
        return root
    }

    /// Soft spoke shave tool.
    static func spokeShaveTool(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSpokeShaveGeo"
        let body = softCapsule(radius: 0.03, height: 0.4, material: material)
        body.eulerAngles.z = .pi / 2; root.addChildNode(body)
        let blade = SCNNode(geometry: SCNBox(width: 0.15, height: 0.02, length: 0.05, chamferRadius: 0.005))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4)
        blade.position.x = 0.15; blade.name = "htShaveBlade"; root.addChildNode(blade)
        return root
    }

    /// Soft wagon tire iron.
    static func wagonTireIron() -> SCNNode {
        let root = SCNNode(); root.name = "htTireIronGeo"
        let iron = softCapsule(radius: 0.025, height: 0.8, material: Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35))
        iron.position.y = 0.4; iron.name = "htIronMetal"; iron.castsShadow = true; root.addChildNode(iron)
        return root
    }

    /// Soft ice cream cart.
    static func iceCreamCart(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCreamCartGeo"
        let body = SCNNode(geometry: SCNBox(width: 1.4, height: 0.9, length: 0.8, chamferRadius: 0.04))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1), roughness: 0.7)
        body.position.y = 0.7; body.castsShadow = true; root.addChildNode(body)
        for x: Float in [-0.5, 0.5] {
            let wheel = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.08))
            wheel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.28, blue: 0.25, alpha: 1), roughness: 0.85)
            wheel.eulerAngles.z = .pi / 2; wheel.position = SCNVector3(x, 0.22, 0); root.addChildNode(wheel)
        }
        let top = SCNNode(geometry: SCNBox(width: 1.5, height: 0.08, length: 0.9, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material; top.position.y = 1.2; root.addChildNode(top)
        return root
    }

    /// Soft ice cream scoops.
    static func iceCreamScoops() -> SCNNode {
        let root = SCNNode(); root.name = "htScoopsGeo"
        for i in 0..<3 {
            let scoop = SCNNode(geometry: SCNSphere(radius: 0.05))
            scoop.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.7, blue: 0.72, alpha: 1), roughness: 0.35, metalness: 0.4)
            scoop.position = SCNVector3(Float(i) * 0.15 - 0.15, 0, 0)
            let handle = softCapsule(radius: 0.012, height: 0.25, material: Materials3D.wood())
            handle.position = SCNVector3(Float(i) * 0.15 - 0.15, -0.12, 0); root.addChildNode(scoop); root.addChildNode(handle)
        }
        return root
    }

    /// Soft syrup jar row.
    static func syrupJarRow() -> SCNNode {
        let root = SCNNode(); root.name = "htSyrupJarsGeo"
        let colors: [UIColor] = [
            UIColor(red: 0.55, green: 0.25, blue: 0.2, alpha: 0.85),
            UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 0.85),
            UIColor(red: 0.7, green: 0.45, blue: 0.25, alpha: 0.85),
            UIColor(red: 0.45, green: 0.3, blue: 0.5, alpha: 0.85),
        ]
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.16))
            let m = Materials3D.satin(colors[i], roughness: 0.2, metalness: 0.05); m.transparency = 0.7
            jar.geometry?.firstMaterial = m; jar.position = SCNVector3(Float(i) * 0.14 - 0.21, 0.08, 0)
            jar.name = "htSyrup-\(i)"; jar.castsShadow = true; root.addChildNode(jar)
        }
        return root
    }

    /// Soft cream stand awning.
    static func creamStandAwning() -> SCNNode {
        let root = SCNNode(); root.name = "htCreamAwningGeo"
        let awning = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 1.2, chamferRadius: 0.02))
        awning.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.5, alpha: 1), roughness: 0.85)
        awning.eulerAngles.x = -0.15; awning.castsShadow = true; root.addChildNode(awning)
        for x: Float in [-0.8, 0.8] {
            let post = softCapsule(radius: 0.03, height: 1.0, material: Materials3D.wood())
            post.position = SCNVector3(x, -0.5, 0.5); root.addChildNode(post)
        }
        return root
    }

    /// Soft cream stool.
    static func creamStool(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCreamStool-\(index)"
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.06))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.5; seat.castsShadow = true; root.addChildNode(seat)
        let leg = softCapsule(radius: 0.03, height: 0.5, material: material)
        leg.position.y = 0.25; root.addChildNode(leg)
        return root
    }

    /// Soft cream chalk board.
    static func creamChalkBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCreamChalkGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.7, height: 0.5, length: 0.06, chamferRadius: 0.015))
        frame.geometry?.firstMaterial = material; frame.castsShadow = true; root.addChildNode(frame)
        let slate = SCNNode(geometry: SCNBox(width: 0.6, height: 0.4, length: 0.02, chamferRadius: 0.005))
        slate.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.25, blue: 0.22, alpha: 1), roughness: 0.95)
        slate.position.z = 0.03; root.addChildNode(slate)
        return root
    }

    /// Soft waffle cone holder.
    static func waffleConeHolder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htConeHolderGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.15))
        base.geometry?.firstMaterial = material; base.castsShadow = true; root.addChildNode(base)
        for i in 0..<4 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.04, height: 0.18))
            cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.7, blue: 0.4, alpha: 1), roughness: 0.9)
            let a = Float(i) / 4 * .pi * 2
            cone.position = SCNVector3(cos(a) * 0.07, 0.2, sin(a) * 0.07)
            cone.name = "htCone-\(i)"; root.addChildNode(cone)
        }
        return root
    }

    /// Soft cream ice chest.
    static func creamIceChest(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htIceChestGeo"
        let chest = SCNNode(geometry: SCNBox(width: 0.7, height: 0.5, length: 0.5, chamferRadius: 0.03))
        chest.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.65, alpha: 1), roughness: 0.6)
        chest.position.y = 0.25; chest.castsShadow = true; root.addChildNode(chest)
        let lid = SCNNode(geometry: SCNBox(width: 0.72, height: 0.06, length: 0.52, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; lid.position.y = 0.53; root.addChildNode(lid)
        return root
    }

    /// Soft napkin caddy.
    static func napkinCaddy(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htNapkinCaddyGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.18, height: 0.12, length: 0.12, chamferRadius: 0.01))
        box.geometry?.firstMaterial = material; box.castsShadow = true; root.addChildNode(box)
        let paper = SCNNode(geometry: SCNBox(width: 0.14, height: 0.1, length: 0.02, chamferRadius: 0.002))
        paper.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.95, blue: 0.92, alpha: 1), roughness: 0.9)
        paper.position.z = 0.04; root.addChildNode(paper)
        return root
    }

    /// Soft sprinkle tin.
    static func sprinkleTin(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSprinkle-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.9, green: 0.3, blue: 0.4, alpha: 1),
            UIColor(red: 0.3, green: 0.6, blue: 0.9, alpha: 1),
            UIColor(red: 0.95, green: 0.8, blue: 0.2, alpha: 1),
            UIColor(red: 0.4, green: 0.75, blue: 0.4, alpha: 1),
        ]
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.1))
        tin.geometry?.firstMaterial = Materials3D.satin(colors[index % 4], roughness: 0.4, metalness: 0.2)
        tin.position.y = 0.05; tin.castsShadow = true; root.addChildNode(tin)
        return root
    }

    /// Soft whip cream can.
    static func whipCreamCan() -> SCNNode {
        let root = SCNNode(); root.name = "htWhipCanGeo"
        let can = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.22))
        can.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.85, green: 0.85, blue: 0.88, alpha: 1), roughness: 0.35, metalness: 0.4)
        can.position.y = 0.11; can.castsShadow = true; root.addChildNode(can)
        let nozzle = softCapsule(radius: 0.015, height: 0.08, material: can.geometry!.firstMaterial!)
        nozzle.position.y = 0.26; root.addChildNode(nozzle)
        return root
    }

    /// Soft cream menu card.
    static func creamMenuCard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMenuCardGeo"
        let card = SCNNode(geometry: SCNBox(width: 0.25, height: 0.35, length: 0.02, chamferRadius: 0.005))
        card.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.98, green: 0.95, blue: 0.88, alpha: 1), roughness: 0.85)
        card.castsShadow = true; root.addChildNode(card)
        let stand = softCapsule(radius: 0.015, height: 0.15, material: material)
        stand.position.y = -0.2; root.addChildNode(stand)
        return root
    }

    /// Soft flower bloom bucket.
    static func flowerBloomBucket(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBloomBucket-\(index)"
        let bucket = GeometryKit3D.ranchBucket(color: UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1))
        root.addChildNode(bucket)
        let colors: [UIColor] = [
            UIColor(red: 0.9, green: 0.35, blue: 0.45, alpha: 1),
            UIColor(red: 0.95, green: 0.75, blue: 0.3, alpha: 1),
            UIColor(red: 0.6, green: 0.4, blue: 0.75, alpha: 1),
            UIColor(red: 0.95, green: 0.55, blue: 0.7, alpha: 1),
        ]
        for i in 0..<5 {
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
            bloom.geometry?.firstMaterial = Materials3D.matte(colors[index % 4], roughness: 0.85)
            let a = Float(i) / 5 * .pi * 2
            bloom.position = SCNVector3(cos(a) * 0.12, 0.45 + Float(i % 2) * 0.1, sin(a) * 0.12)
            bloom.name = "htBloom-\(i)"; root.addChildNode(bloom)
        }
        return root
    }

    /// Soft flower wreath stand.
    static func flowerWreathStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWreathStandGeo"
        let post = softCapsule(radius: 0.04, height: 1.6, material: material)
        post.position.y = 0.8; root.addChildNode(post)
        let wreath = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.08))
        wreath.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9)
        wreath.position.y = 1.3; wreath.name = "htWreath"; wreath.castsShadow = true; root.addChildNode(wreath)
        return root
    }

    /// Soft seed packet rack.
    static func seedPacketRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSeedRackGeo"
        let rack = SCNNode(geometry: SCNBox(width: 0.6, height: 0.4, length: 0.1, chamferRadius: 0.015))
        rack.geometry?.firstMaterial = material; rack.castsShadow = true; root.addChildNode(rack)
        for i in 0..<6 {
            let pkt = SCNNode(geometry: SCNBox(width: 0.08, height: 0.12, length: 0.01, chamferRadius: 0.002))
            pkt.geometry?.firstMaterial = Materials3D.matte(
                [UIColor(red: 0.9, green: 0.85, blue: 0.6, alpha: 1),
                 UIColor(red: 0.7, green: 0.85, blue: 0.7, alpha: 1),
                 UIColor(red: 0.85, green: 0.7, blue: 0.75, alpha: 1)][i % 3], roughness: 0.9)
            pkt.position = SCNVector3(Float(i % 3) * 0.15 - 0.15, Float(i / 3) * 0.15 - 0.05, 0.06)
            pkt.name = "htSeedPkt-\(i)"; root.addChildNode(pkt)
        }
        return root
    }

    /// Soft flower wrap table.
    static func flowerWrapTable(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWrapTableGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.6, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material; top.position.y = 0.8; top.castsShadow = true; root.addChildNode(top)
        for x: Float in [-0.45, 0.45] {
            let leg = softCapsule(radius: 0.04, height: 0.8, material: material)
            leg.position = SCNVector3(x, 0.4, 0); root.addChildNode(leg)
        }
        return root
    }

    /// Soft ribbon spool rack.
    static func ribbonSpoolRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRibbonRackGeo"
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.3, blue: 0.4, alpha: 1),
            UIColor(red: 0.95, green: 0.85, blue: 0.4, alpha: 1),
            UIColor(red: 0.4, green: 0.55, blue: 0.85, alpha: 1),
            UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1),
        ]
        for i in 0..<4 {
            let spool = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.1))
            spool.geometry?.firstMaterial = Materials3D.matte(colors[i], roughness: 0.8)
            spool.eulerAngles.z = .pi / 2; spool.position = SCNVector3(Float(i) * 0.18 - 0.27, 0, 0)
            spool.name = "htRibbon-\(i)"; spool.castsShadow = true; root.addChildNode(spool)
        }
        let bar = softCapsule(radius: 0.015, height: 0.8, material: material)
        bar.eulerAngles.z = .pi / 2; root.addChildNode(bar)
        return root
    }

    /// Soft posy crate.
    static func posyCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPosyCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.45, chamferRadius: 0.025))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.18; crate.castsShadow = true; root.addChildNode(crate)
        for i in 0..<3 {
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.07))
            bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.6, alpha: 1), roughness: 0.85)
            bloom.position = SCNVector3(Float(i) * 0.15 - 0.15, 0.4, 0); bloom.name = "htPosy-\(i)"; root.addChildNode(bloom)
        }
        return root
    }

    /// Soft flower watering can.
    static func flowerWateringCan(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWateringCan-\(index)"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.25))
        body.geometry?.firstMaterial = Materials3D.satin(
            index % 2 == 0 ? UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1) : UIColor(red: 0.55, green: 0.45, blue: 0.35, alpha: 1),
            roughness: 0.5, metalness: 0.2)
        body.position.y = 0.15; body.castsShadow = true; root.addChildNode(body)
        let spout = softCapsule(radius: 0.025, height: 0.3, material: body.geometry!.firstMaterial!)
        spout.eulerAngles.z = 0.7; spout.position = SCNVector3(0.18, 0.2, 0); root.addChildNode(spout)
        return root
    }

    /// Soft flower display risers.
    static func flowerDisplayRisers(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDisplayRisersGeo"
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(width: CGFloat(1.0 - Double(i) * 0.15), height: 0.12, length: 0.35, chamferRadius: 0.015))
            step.geometry?.firstMaterial = material
            step.position = SCNVector3(0, Float(i) * 0.15 + 0.06, Float(i) * -0.15)
            step.castsShadow = true; root.addChildNode(step)
        }
        return root
    }

    /// Soft flower price chalk.
    static func flowerPriceChalk(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerChalkGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.05, chamferRadius: 0.012))
        frame.geometry?.firstMaterial = material; frame.castsShadow = true; root.addChildNode(frame)
        let slate = SCNNode(geometry: SCNBox(width: 0.42, height: 0.28, length: 0.02, chamferRadius: 0.005))
        slate.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.22, green: 0.28, blue: 0.24, alpha: 1), roughness: 0.95)
        slate.position.z = 0.03; root.addChildNode(slate)
        return root
    }

    /// Soft wrap tissue rolls.
    static func wrapTissueRolls() -> SCNNode {
        let root = SCNNode(); root.name = "htTissueRollsGeo"
        for i in 0..<3 {
            let roll = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.2))
            roll.geometry?.firstMaterial = Materials3D.matte(
                [UIColor(red: 0.95, green: 0.9, blue: 0.9, alpha: 1),
                 UIColor(red: 0.9, green: 0.95, blue: 0.9, alpha: 1),
                 UIColor(red: 0.95, green: 0.95, blue: 0.85, alpha: 1)][i], roughness: 0.9)
            roll.eulerAngles.z = .pi / 2; roll.position = SCNVector3(Float(i) * 0.15 - 0.15, 0, 0)
            roll.name = "htTissue-\(i)"; roll.castsShadow = true; root.addChildNode(roll)
        }
        return root
    }

    /// Soft flower clippers.
    static func flowerClippers() -> SCNNode {
        let root = SCNNode(); root.name = "htClippersGeo"
        let blade = SCNNode(geometry: SCNBox(width: 0.2, height: 0.03, length: 0.05, chamferRadius: 0.008))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4)
        blade.name = "htClipBlade"; blade.castsShadow = true; root.addChildNode(blade)
        let handle = softCapsule(radius: 0.015, height: 0.15, material: Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.85))
        handle.position.x = -0.15; root.addChildNode(handle)
        return root
    }

    /// Soft flower shade umbrella.
    static func flowerShadeUmbrella(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerUmbrellaGeo"
        let pole = softCapsule(radius: 0.03, height: 2.2, material: material)
        pole.position.y = 1.1; root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.9, height: 0.35))
        canopy.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.55, blue: 0.6, alpha: 1), roughness: 0.85)
        canopy.position.y = 2.15; canopy.castsShadow = true; root.addChildNode(canopy)
        return root
    }

    /// Soft raised granary bin.
    static func granaryRaisedBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGranaryBinGeo"
        let bin = SCNNode(geometry: SCNBox(width: 2.2, height: 2.5, length: 2.0, chamferRadius: 0.05))
        bin.geometry?.firstMaterial = material
        bin.position.y = 1.5
        bin.castsShadow = true
        root.addChildNode(bin)
        for xSign: Float in [-0.9, 0.9] {
            for zSign: Float in [-0.8, 0.8] {
                let leg = softCapsule(radius: 0.08, height: 0.6, material: material)
                leg.position = SCNVector3(xSign, 0.3, zSign)
                root.addChildNode(leg)
            }
        }
        let roof = SCNNode(geometry: SCNPyramid(width: 2.5, height: 0.6, length: 2.3))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.32, blue: 0.25, alpha: 1),
            roughness: 0.9
        )
        roof.position.y = 3.05
        root.addChildNode(roof)
        return root
    }

    /// Soft grain auger.
    static func grainAuger(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGrainAugerGeo"
        let tube = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 2.5))
        tube.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.55,
            metalness: 0.3
        )
        tube.eulerAngles.z = .pi / 3
        tube.position = SCNVector3(0.6, 1.0, 0)
        tube.name = "htAugerTube"
        tube.castsShadow = true
        root.addChildNode(tube)
        let stand = softCapsule(radius: 0.05, height: 1.2, material: material)
        stand.position.y = 0.6
        root.addChildNode(stand)
        return root
    }

    /// Soft granary unload chute.
    static func granaryUnloadChute(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htUnloadChuteGeo"
        let chute = SCNNode(geometry: SCNBox(width: 0.4, height: 0.1, length: 1.2, chamferRadius: 0.015))
        chute.geometry?.firstMaterial = material
        chute.eulerAngles.x = 0.5
        chute.castsShadow = true
        root.addChildNode(chute)
        return root
    }

    /// Soft granary catwalk.
    static func granaryCatwalk(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCatwalkGeo"
        let deck = SCNNode(geometry: SCNBox(width: 2.4, height: 0.08, length: 0.6, chamferRadius: 0.015))
        deck.geometry?.firstMaterial = material
        deck.castsShadow = true
        root.addChildNode(deck)
        for xSign: Float in [-1.1, 1.1] {
            let rail = softCapsule(radius: 0.03, height: 0.7, material: material)
            rail.position = SCNVector3(xSign, 0.4, 0.25)
            root.addChildNode(rail)
        }
        let hand = softCapsule(radius: 0.025, height: 2.3, material: material)
        hand.eulerAngles.z = .pi / 2
        hand.position = SCNVector3(0, 0.7, 0.25)
        root.addChildNode(hand)
        return root
    }

    /// Soft granary roof vent.
    static func granaryRoofVent(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRoofVentGeo"
        let vent = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: 0.3, chamferRadius: 0.02))
        vent.geometry?.firstMaterial = material
        vent.castsShadow = true
        root.addChildNode(vent)
        let cap = SCNNode(geometry: SCNBox(width: 0.45, height: 0.05, length: 0.4, chamferRadius: 0.01))
        cap.geometry?.firstMaterial = material
        cap.position.y = 0.15
        root.addChildNode(cap)
        return root
    }

    /// Soft grain weigh scale.
    static func grainWeighScale(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWeighScaleGeo"
        let platform = SCNNode(geometry: SCNBox(width: 0.8, height: 0.1, length: 0.6, chamferRadius: 0.02))
        platform.geometry?.firstMaterial = material
        platform.position.y = 0.15
        platform.castsShadow = true
        root.addChildNode(platform)
        let dial = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.05))
        dial.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
            roughness: 0.5,
            metalness: 0.3
        )
        dial.eulerAngles.x = .pi / 2
        dial.position = SCNVector3(0, 0.5, -0.2)
        dial.name = "htScaleDial"
        root.addChildNode(dial)
        return root
    }

    /// Soft grain moisture probe.
    static func grainMoistureProbe() -> SCNNode {
        let root = SCNNode()
        root.name = "htMoistureProbeGeo"
        let probe = softCapsule(
            radius: 0.02,
            height: 1.0,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.5,
                metalness: 0.35
            )
        )
        probe.position.y = 0.3
        probe.name = "htProbeMetal"
        root.addChildNode(probe)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.005, bottomRadius: 0.02, height: 0.1))
        tip.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.45,
            metalness: 0.4
        )
        tip.position.y = -0.25
        root.addChildNode(tip)
        return root
    }

    /// Soft grain spill pad.
    static func grainSpillPad(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htSpillPad-\(index)"
        let pad = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.25 + Double(index % 2) * 0.08), height: 0.04))
        pad.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.8, green: 0.7, blue: 0.4, alpha: 1),
            roughness: 0.96
        )
        pad.position.y = 0.02
        pad.name = "htSpillGrain"
        root.addChildNode(pad)
        return root
    }

    /// Soft granary manhole cover.
    static func granaryManhole() -> SCNNode {
        let root = SCNNode()
        root.name = "htManholeGeo"
        let cover = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.06))
        cover.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.55,
            metalness: 0.3
        )
        cover.name = "htManholeCover"
        cover.castsShadow = true
        root.addChildNode(cover)
        return root
    }

    /// Soft grain dust collector.
    static func grainDustCollector(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDustCollectorGeo"
        let can = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 1.2))
        can.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1),
            roughness: 0.85
        )
        can.position.y = 0.7
        can.castsShadow = true
        root.addChildNode(can)
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.1, bottomRadius: 0.35, height: 0.4))
        cone.geometry?.firstMaterial = can.geometry?.firstMaterial
        cone.position.y = 1.5
        root.addChildNode(cone)
        return root
    }

    /// Soft ranch pump jack.
    static func ranchPumpJack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPumpJackGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.8, height: 0.2, length: 0.5, chamferRadius: 0.02))
        base.geometry?.firstMaterial = material
        base.position.y = 0.1
        base.castsShadow = true
        root.addChildNode(base)
        let post = softCapsule(radius: 0.05, height: 1.2, material: material)
        post.position.y = 0.7
        root.addChildNode(post)
        let arm = softCapsule(radius: 0.04, height: 1.0, material: material)
        arm.eulerAngles.z = 0.4
        arm.position = SCNVector3(0.3, 1.2, 0)
        root.addChildNode(arm)
        let head = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.15, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.55,
            metalness: 0.3
        )
        head.position = SCNVector3(0.7, 1.0, 0)
        head.name = "htPumpHead"
        root.addChildNode(head)
        return root
    }

    /// Soft ranch cistern.
    static func ranchCistern() -> SCNNode {
        let root = SCNNode()
        root.name = "htCisternGeo"
        let tank = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 1.4))
        (tank.geometry as? SCNCylinder)?.radialSegmentCount = 16
        tank.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.55, blue: 0.52, alpha: 1),
            roughness: 0.8
        )
        tank.position.y = 0.7
        tank.castsShadow = true
        root.addChildNode(tank)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.72, height: 0.08))
        lid.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.45, blue: 0.42, alpha: 1),
            roughness: 0.75
        )
        lid.position.y = 1.45
        root.addChildNode(lid)
        return root
    }

    /// Soft pump pipe run.
    static func pumpPipeRun() -> SCNNode {
        let root = SCNNode()
        root.name = "htPipeRunGeo"
        for i in 0..<3 {
            let pipe = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.8))
            pipe.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.45, green: 0.48, blue: 0.5, alpha: 1),
                roughness: 0.5,
                metalness: 0.35
            )
            pipe.eulerAngles.z = .pi / 2
            pipe.position = SCNVector3(Float(i) * 0.7, 0, 0)
            pipe.name = "htPipe-\(i)"
            pipe.castsShadow = true
            root.addChildNode(pipe)
        }
        return root
    }

    /// Soft pump valve wheel.
    static func pumpValveWheel() -> SCNNode {
        let root = SCNNode()
        root.name = "htValveWheelGeo"
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
        wheel.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.35, blue: 0.25, alpha: 1),
            roughness: 0.55,
            metalness: 0.25
        )
        wheel.name = "htValveMetal"
        wheel.castsShadow = true
        root.addChildNode(wheel)
        let stem = softCapsule(
            radius: 0.015,
            height: 0.25,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.5,
                metalness: 0.3
            )
        )
        stem.position.z = -0.1
        root.addChildNode(stem)
        return root
    }

    /// Soft pump pressure gauge.
    static func pumpPressureGauge() -> SCNNode {
        let root = SCNNode()
        root.name = "htPressureGaugeGeo"
        let face = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.04))
        face.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 1),
            roughness: 0.4
        )
        face.eulerAngles.x = .pi / 2
        face.castsShadow = true
        root.addChildNode(face)
        let bezel = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.015))
        bezel.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.5,
            metalness: 0.35
        )
        bezel.eulerAngles.x = .pi / 2
        root.addChildNode(bezel)
        return root
    }

    /// Soft pump tool board.
    static func pumpToolBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPumpToolBoard"
        let board = SCNNode(geometry: SCNBox(width: 0.8, height: 0.5, length: 0.06, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let tool = softCapsule(radius: 0.015, height: 0.3, material: material)
            tool.position = SCNVector3(Float(i) * 0.18 - 0.27, 0, 0.05)
            root.addChildNode(tool)
        }
        return root
    }

    /// Soft pump hose reel.
    static func pumpHoseReel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHoseReelGeo"
        let reel = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.35))
        reel.geometry?.firstMaterial = material
        reel.eulerAngles.z = .pi / 2
        reel.position.y = 0.4
        reel.castsShadow = true
        root.addChildNode(reel)
        let hose = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.03))
        hose.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.35, green: 0.4, blue: 0.35, alpha: 1),
            roughness: 0.9
        )
        hose.eulerAngles.y = .pi / 2
        hose.position.y = 0.4
        hose.name = "htHose"
        root.addChildNode(hose)
        return root
    }

    /// Soft well head cap.
    static func wellHeadCap() -> SCNNode {
        let root = SCNNode()
        root.name = "htWellCapGeo"
        let cap = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.15))
        cap.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.55,
            metalness: 0.3
        )
        cap.position.y = 0.2
        cap.castsShadow = true
        root.addChildNode(cap)
        let bolt = SCNNode(geometry: SCNBox(width: 0.4, height: 0.05, length: 0.08, chamferRadius: 0.01))
        bolt.geometry?.firstMaterial = cap.geometry?.firstMaterial
        bolt.position.y = 0.3
        root.addChildNode(bolt)
        return root
    }

    /// Soft pump spill basin.
    static func pumpSpillBasin() -> SCNNode {
        let root = SCNNode()
        root.name = "htSpillBasinGeo"
        let basin = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.15))
        basin.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.45, blue: 0.42, alpha: 1),
            roughness: 0.85
        )
        basin.position.y = 0.08
        basin.castsShadow = true
        root.addChildNode(basin)
        return root
    }

    /// Soft pump motor housing.
    static func pumpMotorHousing() -> SCNNode {
        let root = SCNNode()
        root.name = "htMotorHousingGeo"
        let motor = SCNNode(geometry: SCNBox(width: 0.5, height: 0.4, length: 0.4, chamferRadius: 0.03))
        motor.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.42, blue: 0.45, alpha: 1),
            roughness: 0.7
        )
        motor.position.y = 0.25
        motor.castsShadow = true
        motor.name = "htMotorBody"
        root.addChildNode(motor)
        return root
    }

    /// Soft pump filter canister.
    static func pumpFilterCanister() -> SCNNode {
        let root = SCNNode()
        root.name = "htFilterCanGeo"
        let can = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.45))
        can.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.45,
            metalness: 0.25
        )
        can.position.y = 0.25
        can.castsShadow = true
        root.addChildNode(can)
        return root
    }

    /// Soft pump primer cup.
    static func pumpPrimerCup() -> SCNNode {
        let root = SCNNode()
        root.name = "htPrimerCupGeo"
        let cup = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.12))
        cup.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1),
            roughness: 0.8
        )
        cup.position.y = 0.06
        cup.castsShadow = true
        root.addChildNode(cup)
        return root
    }

    /// Soft mill water wheel.
    static func millWaterWheel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillWaterWheel"
        let hub = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.25))
        hub.geometry?.firstMaterial = material
        hub.eulerAngles.z = .pi / 2
        hub.position.y = 1.2
        hub.castsShadow = true
        root.addChildNode(hub)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 1.1, pipeRadius: 0.06))
        rim.geometry?.firstMaterial = material
        rim.eulerAngles.y = .pi / 2
        rim.position.y = 1.2
        rim.name = "htWheelRim"
        root.addChildNode(rim)
        for i in 0..<12 {
            let paddle = SCNNode(geometry: SCNBox(width: 0.08, height: 0.35, length: 0.22, chamferRadius: 0.01))
            paddle.geometry?.firstMaterial = material
            let a = Float(i) / 12.0 * .pi * 2
            paddle.position = SCNVector3(cos(a) * 1.0, 1.2 + sin(a) * 1.0, 0)
            paddle.eulerAngles.z = a
            paddle.name = "htPaddle-\(i)"
            paddle.castsShadow = true
            root.addChildNode(paddle)
        }
        let axle = softCapsule(radius: 0.05, height: 1.8, material: material)
        axle.eulerAngles.z = .pi / 2
        axle.position.y = 1.2
        root.addChildNode(axle)
        return root
    }

    /// Soft mill race channel.
    static func millRaceChannel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillRace"
        let channel = SCNNode(geometry: SCNBox(width: 0.8, height: 0.25, length: 3.0, chamferRadius: 0.03))
        channel.geometry?.firstMaterial = material
        channel.position.y = 0.2
        channel.castsShadow = true
        root.addChildNode(channel)
        let water = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 2.7, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.35, green: 0.55, blue: 0.7, alpha: 0.7),
            roughness: 0.2,
            metalness: 0.05
        )
        water.position.y = 0.28
        water.name = "htRaceWater"
        root.addChildNode(water)
        return root
    }

    /// Soft mill grain hopper.
    static func millGrainHopper(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGrainHopperGeo"
        let bin = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.7, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = material
        bin.position.y = 1.1
        bin.castsShadow = true
        root.addChildNode(bin)
        let funnel = SCNNode(geometry: SCNCone(topRadius: 0.1, bottomRadius: 0.4, height: 0.4))
        funnel.geometry?.firstMaterial = material
        funnel.position.y = 0.55
        root.addChildNode(funnel)
        let grain = SCNNode(geometry: SCNBox(width: 0.7, height: 0.2, length: 0.5, chamferRadius: 0.02))
        grain.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.72, blue: 0.35, alpha: 1),
            roughness: 0.95
        )
        grain.position.y = 1.4
        grain.name = "htGrainFill"
        root.addChildNode(grain)
        return root
    }

    /// Soft millstone pair.
    static func millStonePair() -> SCNNode {
        let root = SCNNode()
        root.name = "htMillstonesGeo"
        for (i, y) in [0.15, 0.35].enumerated() {
            let stone = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.18))
            stone.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
                roughness: 0.9,
                map: TextureFactory3D.stonePavers
            )
            stone.position.y = Float(y)
            stone.name = "htMillstone-\(i)"
            stone.castsShadow = true
            root.addChildNode(stone)
        }
        return root
    }

    /// Soft flour sack.
    static func flourSack(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htFlourSack-\(index)"
        let sack = SCNNode(geometry: SCNSphere(radius: 0.22))
        (sack.geometry as? SCNSphere)?.segmentCount = 12
        sack.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1),
            roughness: 0.95
        )
        sack.scale = SCNVector3(1.0, 1.3, 0.9)
        sack.position.y = 0.28
        sack.name = "htFlourBody"
        sack.castsShadow = true
        root.addChildNode(sack)
        return root
    }

    /// Soft mill drive shaft.
    static func millDriveShaft(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillShaftGeo"
        let shaft = softCapsule(radius: 0.06, height: 2.2, material: material)
        shaft.eulerAngles.z = .pi / 2
        shaft.name = "htDriveShaft"
        root.addChildNode(shaft)
        let gear = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        gear.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.55,
            metalness: 0.3
        )
        gear.eulerAngles.z = .pi / 2
        gear.position.x = 0.8
        gear.name = "htShaftGear"
        root.addChildNode(gear)
        return root
    }

    /// Soft flour chute.
    static func millFlourChute(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFlourChuteGeo"
        let chute = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 1.0, chamferRadius: 0.015))
        chute.geometry?.firstMaterial = material
        chute.eulerAngles.x = 0.45
        chute.castsShadow = true
        root.addChildNode(chute)
        return root
    }

    /// Soft mill gate lever.
    static func millGateLever(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillLeverGeo"
        let post = softCapsule(radius: 0.04, height: 1.2, material: material)
        post.position.y = 0.6
        root.addChildNode(post)
        let lever = softCapsule(radius: 0.03, height: 0.7, material: material)
        lever.position = SCNVector3(0.25, 1.0, 0)
        lever.eulerAngles.z = 0.6
        root.addChildNode(lever)
        return root
    }

    /// Soft spill board.
    static func millSpillBoard(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSpillBoard-\(index)"
        let board = SCNNode(geometry: SCNBox(width: 0.5, height: 0.06, length: 0.9, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material
        board.position.y = 0.1
        board.castsShadow = true
        root.addChildNode(board)
        return root
    }

    /// Soft meal bin.
    static func millMealBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMealBinGeo"
        let bin = SCNNode(geometry: SCNBox(width: 0.8, height: 0.6, length: 0.6, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.3
        bin.castsShadow = true
        root.addChildNode(bin)
        let meal = SCNNode(geometry: SCNBox(width: 0.65, height: 0.18, length: 0.45, chamferRadius: 0.02))
        meal.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1),
            roughness: 0.96
        )
        meal.position.y = 0.65
        meal.name = "htMealFill"
        root.addChildNode(meal)
        return root
    }

    /// Soft tail race outlet.
    static func millTailRace(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTailRaceGeo"
        let trough = SCNNode(geometry: SCNBox(width: 0.7, height: 0.2, length: 1.8, chamferRadius: 0.025))
        trough.geometry?.firstMaterial = material
        trough.position.y = 0.15
        trough.castsShadow = true
        root.addChildNode(trough)
        return root
    }

    /// Soft miller stool.
    static func millerStool(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillerStoolGeo"
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.06))
        seat.geometry?.firstMaterial = material
        seat.position.y = 0.45
        seat.castsShadow = true
        root.addChildNode(seat)
        let leg = softCapsule(radius: 0.03, height: 0.45, material: material)
        leg.position.y = 0.22
        root.addChildNode(leg)
        return root
    }


    /// Soft cider press frame.
    static func ciderPressFrame(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCiderPressFrame"
        for xSign: Float in [-0.55, 0.55] {
            let post = softCapsule(radius: 0.07, height: 2.0, material: material)
            post.position = SCNVector3(xSign, 1.0, 0)
            root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNBox(width: 1.3, height: 0.15, length: 0.25, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = material
        beam.position.y = 1.9
        beam.castsShadow = true
        root.addChildNode(beam)
        let platen = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.12))
        platen.geometry?.firstMaterial = material
        platen.position.y = 0.9
        platen.name = "htPressPlaten"
        root.addChildNode(platen)
        let base = SCNNode(geometry: SCNBox(width: 1.0, height: 0.2, length: 1.0, chamferRadius: 0.03))
        base.geometry?.firstMaterial = material
        base.position.y = 0.1
        root.addChildNode(base)
        return root
    }

    /// Soft cider apple bin.
    static func ciderAppleBin(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCiderAppleBin-\(index)"
        let bin = SCNNode(geometry: SCNBox(width: 0.7, height: 0.5, length: 0.55, chamferRadius: 0.025))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.25
        bin.castsShadow = true
        root.addChildNode(bin)
        let apples = SCNNode(geometry: SCNBox(width: 0.55, height: 0.2, length: 0.4, chamferRadius: 0.03))
        apples.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.75, green: 0.25, blue: 0.2, alpha: 1),
            roughness: 0.85
        )
        apples.position.y = 0.55
        apples.name = "htAppleFill"
        root.addChildNode(apples)
        return root
    }

    /// Soft pomace pile.
    static func pomacePile() -> SCNNode {
        let root = SCNNode()
        root.name = "htPomacePileGeo"
        let mound = SCNNode(geometry: SCNSphere(radius: 0.35))
        (mound.geometry as? SCNSphere)?.segmentCount = 12
        mound.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1),
            roughness: 0.97
        )
        mound.scale = SCNVector3(1.3, 0.5, 1.1)
        mound.position.y = 0.15
        mound.name = "htPomaceMound"
        mound.castsShadow = true
        root.addChildNode(mound)
        return root
    }

    /// Soft cider barrel.
    static func ciderBarrel(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCiderBarrel-\(index)"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.65))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 14
        barrel.geometry?.firstMaterial = material
        barrel.position.y = 0.33
        barrel.castsShadow = true
        root.addChildNode(barrel)
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.33, pipeRadius: 0.015))
        band.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.7
        )
        band.position.y = 0.45
        root.addChildNode(band)
        return root
    }

    /// Soft apple crush trough.
    static func appleCrushTrough(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCrushTroughGeo"
        let trough = SCNNode(geometry: SCNBox(width: 1.2, height: 0.35, length: 0.5, chamferRadius: 0.03))
        trough.geometry?.firstMaterial = material
        trough.position.y = 0.3
        trough.castsShadow = true
        root.addChildNode(trough)
        let mash = SCNNode(geometry: SCNBox(width: 1.0, height: 0.12, length: 0.35, chamferRadius: 0.02))
        mash.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.7, green: 0.45, blue: 0.3, alpha: 1),
            roughness: 0.95
        )
        mash.position.y = 0.5
        mash.name = "htMashFill"
        root.addChildNode(mash)
        return root
    }

    /// Soft cider screw jack.
    static func ciderScrewJack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htScrewJackGeo"
        let screw = softCapsule(
            radius: 0.04,
            height: 0.9,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.5,
                metalness: 0.35
            )
        )
        screw.position.y = 0.2
        screw.name = "htScrewMetal"
        root.addChildNode(screw)
        let handle = softCapsule(radius: 0.025, height: 0.6, material: material)
        handle.eulerAngles.z = .pi / 2
        handle.position.y = 0.55
        root.addChildNode(handle)
        return root
    }

    /// Soft cider juice pail.
    static func ciderJuicePail(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htJuicePail-\(index)"
        let pail = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.28))
        pail.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1),
            roughness: 0.8
        )
        pail.position.y = 0.14
        pail.castsShadow = true
        root.addChildNode(pail)
        let juice = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.08))
        juice.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.85, green: 0.65, blue: 0.25, alpha: 0.85),
            roughness: 0.25,
            metalness: 0.05
        )
        juice.position.y = 0.28
        juice.name = "htJuiceFill"
        root.addChildNode(juice)
        return root
    }

    /// Soft press cloth rack.
    static func pressClothRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPressClothRack"
        let rail = softCapsule(radius: 0.03, height: 1.2, material: material)
        rail.eulerAngles.z = .pi / 2
        rail.position.y = 1.2
        root.addChildNode(rail)
        for i in 0..<3 {
            let cloth = SCNNode(geometry: SCNPlane(width: 0.3, height: 0.7))
            cloth.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.9, green: 0.88, blue: 0.8, alpha: 1),
                roughness: 0.95
            )
            cloth.position = SCNVector3(Float(i) * 0.35 - 0.35, 0.85, 0)
            cloth.name = "htPressCloth-\(i)"
            root.addChildNode(cloth)
        }
        return root
    }

    /// Soft cider orchard ladder.
    static func ciderOrchardLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCiderLadderGeo"
        for xSign: Float in [-0.2, 0.2] {
            let rail = softCapsule(radius: 0.03, height: 2.4, material: material)
            rail.position = SCNVector3(xSign, 1.2, 0)
            root.addChildNode(rail)
        }
        for i in 0..<8 {
            let rung = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.05, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = material
            rung.position.y = Float(i) * 0.28 + 0.25
            root.addChildNode(rung)
        }
        return root
    }

    /// Soft cider must jug.
    static func ciderMustJug(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htMustJug-\(index)"
        let jug = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.2))
        jug.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.4, blue: 0.3, alpha: 1),
            roughness: 0.35,
            metalness: 0.08
        )
        jug.position.y = 0.1
        jug.name = "htMustBody"
        jug.castsShadow = true
        root.addChildNode(jug)
        return root
    }

    /// Soft cider press bench.
    static func ciderPressBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPressBenchGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.1, height: 0.08, length: 0.45, chamferRadius: 0.015))
        top.geometry?.firstMaterial = material
        top.position.y = 0.7
        top.castsShadow = true
        root.addChildNode(top)
        for xSign: Float in [-0.45, 0.45] {
            let leg = softCapsule(radius: 0.035, height: 0.7, material: material)
            leg.position = SCNVector3(xSign, 0.35, 0)
            root.addChildNode(leg)
        }
        return root
    }

    /// Soft cider drip tray.
    static func ciderDripTray(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDripTrayGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.9, height: 0.06, length: 0.9, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = material
        tray.castsShadow = true
        root.addChildNode(tray)
        let lip = SCNNode(geometry: SCNBox(width: 0.95, height: 0.08, length: 0.08, chamferRadius: 0.01))
        lip.geometry?.firstMaterial = material
        lip.position.z = 0.45
        root.addChildNode(lip)
        return root
    }


    /// Soft chicken coop house.
    static func chickenCoopHouse(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htChickenCoopHouse"
        let body = SCNNode(geometry: SCNBox(width: 1.8, height: 1.2, length: 1.2, chamferRadius: 0.04))
        body.geometry?.firstMaterial = material
        body.position.y = 0.7
        body.castsShadow = true
        root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 2.0, height: 0.1, length: 1.4, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.35, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        roof.position.y = 1.45
        roof.eulerAngles.x = 0.1
        roof.name = "htCoopRoof"
        root.addChildNode(roof)
        let door = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.06, chamferRadius: 0.01))
        door.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.35, green: 0.28, blue: 0.22, alpha: 1),
            roughness: 0.9
        )
        door.position = SCNVector3(0, 0.4, 0.62)
        root.addChildNode(door)
        return root
    }

    /// Soft coop nest boxes.
    static func coopNestBoxes(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htNestBoxesGeo"
        for i in 0..<3 {
            let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.3, length: 0.35, chamferRadius: 0.02))
            box.geometry?.firstMaterial = material
            box.position = SCNVector3(Float(i) * 0.4 - 0.4, 0.15, 0)
            box.castsShadow = true
            root.addChildNode(box)
            let straw = SCNNode(geometry: SCNBox(width: 0.28, height: 0.06, length: 0.28, chamferRadius: 0.01))
            straw.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.8, green: 0.7, blue: 0.4, alpha: 1),
                roughness: 0.95
            )
            straw.position = SCNVector3(Float(i) * 0.4 - 0.4, 0.28, 0)
            straw.name = "htNestStraw-\(i)"
            root.addChildNode(straw)
        }
        return root
    }

    /// Soft chicken run fence.
    static func chickenRunFence(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htChickenRunFence"
        for i in 0..<6 {
            let post = softCapsule(radius: 0.035, height: 0.9, material: material)
            post.position = SCNVector3(Float(i) * 0.7 - 1.75, 0.45, 0)
            root.addChildNode(post)
        }
        let mesh = SCNNode(geometry: SCNPlane(width: 3.5, height: 0.7))
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 0.4)
        m.roughness.contents = NSNumber(value: 0.7)
        m.metalness.contents = NSNumber(value: 0.15)
        m.isDoubleSided = true
        m.transparency = 0.5
        mesh.geometry?.firstMaterial = m
        mesh.position.y = 0.45
        mesh.name = "htRunMesh"
        root.addChildNode(mesh)
        return root
    }

    /// Soft hen feed trough.
    static func henFeedTrough(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHenFeedTrough"
        let trough = SCNNode(geometry: SCNBox(width: 0.9, height: 0.15, length: 0.25, chamferRadius: 0.02))
        trough.geometry?.firstMaterial = material
        trough.position.y = 0.12
        trough.castsShadow = true
        root.addChildNode(trough)
        let feed = SCNNode(geometry: SCNBox(width: 0.75, height: 0.06, length: 0.18, chamferRadius: 0.01))
        feed.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1),
            roughness: 0.95
        )
        feed.position.y = 0.2
        feed.name = "htHenFeed"
        root.addChildNode(feed)
        return root
    }

    /// Soft hen waterer.
    static func henWaterer() -> SCNNode {
        let root = SCNNode()
        root.name = "htHenWatererGeo"
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.3))
        jar.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.7, green: 0.75, blue: 0.8, alpha: 0.7),
            roughness: 0.25,
            metalness: 0.05
        )
        jar.position.y = 0.25
        jar.castsShadow = true
        root.addChildNode(jar)
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.05))
        dish.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.5, blue: 0.48, alpha: 1),
            roughness: 0.8
        )
        dish.position.y = 0.05
        root.addChildNode(dish)
        return root
    }

    /// Soft hen dust bath.
    static func henDustBath() -> SCNNode {
        let root = SCNNode()
        root.name = "htDustBathGeo"
        let pit = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.08))
        pit.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.45, blue: 0.32, alpha: 1),
            roughness: 0.97
        )
        pit.position.y = 0.04
        pit.name = "htDustPit"
        pit.castsShadow = false
        root.addChildNode(pit)
        return root
    }

    /// Soft coop roost bars.
    static func coopRoostBars(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRoostBarsGeo"
        for i in 0..<3 {
            let bar = softCapsule(radius: 0.025, height: 1.2, material: material)
            bar.eulerAngles.z = .pi / 2
            bar.position = SCNVector3(0, Float(i) * 0.25, 0)
            bar.name = "htRoost-\(i)"
            root.addChildNode(bar)
        }
        return root
    }

    /// Soft egg collect basket.
    static func eggCollectBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htEggBasketGeo"
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.22))
        basket.geometry?.firstMaterial = material
        basket.position.y = 0.11
        basket.castsShadow = true
        root.addChildNode(basket)
        for i in 0..<3 {
            let egg = SCNNode(geometry: SCNSphere(radius: 0.035))
            egg.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 1),
                roughness: 0.7
            )
            egg.scale = SCNVector3(1, 1.25, 1)
            egg.position = SCNVector3(Float(i) * 0.06 - 0.06, 0.22, 0)
            egg.name = "htEgg-\(i)"
            root.addChildNode(egg)
        }
        return root
    }

    /// Soft scratch grain scatter.
    static func scratchGrainScatter(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htScratch-\(index)"
        let grain = SCNNode(geometry: SCNSphere(radius: CGFloat(0.08 + Double(index % 2) * 0.03)))
        grain.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.7, green: 0.6, blue: 0.35, alpha: 1),
            roughness: 0.96
        )
        grain.scale = SCNVector3(1.5, 0.2, 1.3)
        grain.position.y = 0.02
        grain.name = "htScratchGrain"
        root.addChildNode(grain)
        return root
    }

    /// Soft coop entry ramp.
    static func coopEntryRamp(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCoopRampGeo"
        let ramp = SCNNode(geometry: SCNBox(width: 0.4, height: 0.06, length: 0.9, chamferRadius: 0.01))
        ramp.geometry?.firstMaterial = material
        ramp.eulerAngles.x = -0.35
        ramp.position.y = 0.2
        ramp.castsShadow = true
        root.addChildNode(ramp)
        return root
    }

    /// Soft broody hen box.
    static func broodyHenBox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBroodyBoxGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.5, height: 0.4, length: 0.45, chamferRadius: 0.025))
        box.geometry?.firstMaterial = material
        box.position.y = 0.2
        box.castsShadow = true
        root.addChildNode(box)
        return root
    }

    /// Soft hen grit hopper.
    static func henGritHopper(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGritHopperGeo"
        let hopper = SCNNode(geometry: SCNBox(width: 0.3, height: 0.35, length: 0.25, chamferRadius: 0.02))
        hopper.geometry?.firstMaterial = material
        hopper.position.y = 0.25
        hopper.castsShadow = true
        root.addChildNode(hopper)
        let grit = SCNNode(geometry: SCNBox(width: 0.22, height: 0.08, length: 0.18, chamferRadius: 0.01))
        grit.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.6, green: 0.58, blue: 0.52, alpha: 1),
            roughness: 0.9
        )
        grit.position.y = 0.45
        grit.name = "htGritFill"
        root.addChildNode(grit)
        return root
    }


    /// Soft sheep fold pen rails.
    static func sheepFoldPen(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSheepFoldPen"
        for side in 0..<4 {
            for i in 0..<5 {
                let rail = SCNNode(geometry: SCNBox(
                    width: side % 2 == 0 ? 3.0 : 0.08,
                    height: 0.08,
                    length: side % 2 == 0 ? 0.08 : 2.5,
                    chamferRadius: 0.01
                ))
                rail.geometry?.firstMaterial = material
                let y = 0.3 + Float(i) * 0.25
                if side == 0 { rail.position = SCNVector3(0, y, 1.25) }
                else if side == 1 { rail.position = SCNVector3(0, y, -1.25) }
                else if side == 2 { rail.position = SCNVector3(1.5, y, 0) }
                else { rail.position = SCNVector3(-1.5, y, 0) }
                rail.name = "htFoldRail-\(side)-\(i)"
                rail.castsShadow = true
                root.addChildNode(rail)
            }
        }
        for sx: Float in [-1.4, 1.4] {
            for sz: Float in [-1.15, 1.15] {
                let post = softCapsule(radius: 0.05, height: 1.5, material: material)
                post.position = SCNVector3(sx, 0.75, sz)
                root.addChildNode(post)
            }
        }
        return root
    }

    /// Soft wool bale.
    static func woolBale(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htWoolBale-\(index)"
        let bale = SCNNode(geometry: SCNBox(width: 0.55, height: 0.4, length: 0.4, chamferRadius: 0.04))
        bale.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.9, green: 0.88, blue: 0.82, alpha: 1),
            roughness: 0.97
        )
        bale.position.y = 0.2
        bale.name = "htWoolBody"
        bale.castsShadow = true
        root.addChildNode(bale)
        let tie = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.015))
        tie.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        tie.position.y = 0.2
        tie.eulerAngles.y = .pi / 2
        root.addChildNode(tie)
        return root
    }

    /// Soft shearing bench.
    static func shearingBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShearingBenchGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material
        top.position.y = 0.55
        top.castsShadow = true
        root.addChildNode(top)
        for xSign: Float in [-0.55, 0.55] {
            for zSign: Float in [-0.25, 0.25] {
                let leg = softCapsule(radius: 0.04, height: 0.55, material: material)
                leg.position = SCNVector3(xSign, 0.28, zSign)
                root.addChildNode(leg)
            }
        }
        return root
    }

    /// Soft lamb creep feeder.
    static func lambCreepFeeder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htLambCreepGeo"
        let feeder = SCNNode(geometry: SCNBox(width: 0.8, height: 0.5, length: 0.5, chamferRadius: 0.03))
        feeder.geometry?.firstMaterial = material
        feeder.position.y = 0.3
        feeder.castsShadow = true
        root.addChildNode(feeder)
        let bars = SCNNode(geometry: SCNBox(width: 0.75, height: 0.35, length: 0.06, chamferRadius: 0.01))
        bars.geometry?.firstMaterial = material
        bars.position = SCNVector3(0, 0.35, 0.28)
        root.addChildNode(bars)
        return root
    }

    /// Soft sheep mineral block.
    static func sheepMineralBlock() -> SCNNode {
        let root = SCNNode()
        root.name = "htMineralBlockGeo"
        let block = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.25, chamferRadius: 0.02))
        block.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.7, green: 0.65, blue: 0.55, alpha: 1),
            roughness: 0.9
        )
        block.position.y = 0.1
        block.name = "htMineral"
        block.castsShadow = true
        root.addChildNode(block)
        return root
    }

    /// Soft sheep water trough.
    static func sheepWaterTrough(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSheepTroughGeo"
        let trough = SCNNode(geometry: SCNBox(width: 1.4, height: 0.35, length: 0.45, chamferRadius: 0.03))
        trough.geometry?.firstMaterial = material
        trough.position.y = 0.25
        trough.castsShadow = true
        root.addChildNode(trough)
        let water = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.32, chamferRadius: 0.015))
        water.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.7),
            roughness: 0.2,
            metalness: 0.05
        )
        water.position.y = 0.4
        water.name = "htTroughWater"
        root.addChildNode(water)
        return root
    }

    /// Soft sheep hay rack.
    static func sheepHayRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSheepHayRackGeo"
        let frame = SCNNode(geometry: SCNBox(width: 1.0, height: 0.9, length: 0.35, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = material
        frame.position.y = 0.5
        frame.castsShadow = true
        root.addChildNode(frame)
        let hay = SCNNode(geometry: SCNBox(width: 0.85, height: 0.5, length: 0.25, chamferRadius: 0.03))
        hay.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.75, blue: 0.35, alpha: 1),
            roughness: 0.95
        )
        hay.position.y = 0.55
        hay.name = "htHayFill"
        root.addChildNode(hay)
        return root
    }

    /// Soft hand shears set.
    static func handShearsSet(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHandShearsGeo"
        let blade = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.08, chamferRadius: 0.008))
        blade.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.45,
            metalness: 0.4
        )
        blade.name = "htShearsBlade"
        blade.castsShadow = true
        root.addChildNode(blade)
        let handle = softCapsule(
            radius: 0.02,
            height: 0.2,
            material: Materials3D.wood(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1))
        )
        handle.position.x = -0.25
        root.addChildNode(handle)
        return root
    }

    /// Soft sheep fold gate.
    static func sheepFoldGate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFoldGateGeo"
        let gate = SCNNode(geometry: SCNBox(width: 1.2, height: 1.1, length: 0.08, chamferRadius: 0.015))
        gate.geometry?.firstMaterial = material
        gate.position.y = 0.55
        gate.castsShadow = true
        root.addChildNode(gate)
        for i in 0..<4 {
            let bar = SCNNode(geometry: SCNBox(width: 1.1, height: 0.05, length: 0.04, chamferRadius: 0.008))
            bar.geometry?.firstMaterial = material
            bar.position.y = Float(i) * 0.25 + 0.25
            root.addChildNode(bar)
        }
        return root
    }

    /// Soft sheep shade shelter.
    static func sheepShadeShelter(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFoldShelterGeo"
        for xSign: Float in [-1.0, 1.0] {
            let post = softCapsule(radius: 0.06, height: 1.8, material: material)
            post.position = SCNVector3(xSign, 0.9, 0)
            root.addChildNode(post)
        }
        let roof = SCNNode(geometry: SCNBox(width: 2.4, height: 0.1, length: 1.6, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        roof.position.y = 1.85
        roof.castsShadow = true
        root.addChildNode(roof)
        return root
    }

    /// Soft sheep sorting race.
    static func sheepSortingRace(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSortingRaceGeo"
        for zSign: Float in [-0.4, 0.4] {
            let wall = SCNNode(geometry: SCNBox(width: 2.5, height: 0.9, length: 0.08, chamferRadius: 0.015))
            wall.geometry?.firstMaterial = material
            wall.position = SCNVector3(0, 0.45, zSign)
            wall.castsShadow = true
            root.addChildNode(wall)
        }
        return root
    }

    /// Soft sheep dipping tub.
    static func sheepDippingTub() -> SCNNode {
        let root = SCNNode()
        root.name = "htDippingTubGeo"
        let tub = SCNNode(geometry: SCNBox(width: 1.2, height: 0.5, length: 0.7, chamferRadius: 0.04))
        tub.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.42, blue: 0.4, alpha: 1),
            roughness: 0.8
        )
        tub.position.y = 0.25
        tub.castsShadow = true
        root.addChildNode(tub)
        let liquid = SCNNode(geometry: SCNBox(width: 1.0, height: 0.12, length: 0.55, chamferRadius: 0.02))
        liquid.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.35, green: 0.5, blue: 0.45, alpha: 0.75),
            roughness: 0.3,
            metalness: 0.05
        )
        liquid.position.y = 0.4
        liquid.name = "htDipLiquid"
        root.addChildNode(liquid)
        return root
    }

    /// Soft anvil on oak stump.
    static func anvilOnStump(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htAnvilOnStump"
        let stump = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.55))
        stump.geometry?.firstMaterial = material
        stump.position.y = 0.28
        stump.castsShadow = true
        stump.name = "htAnvilStumpBody"
        root.addChildNode(stump)
        let anvil = SCNNode(geometry: SCNBox(width: 0.7, height: 0.28, length: 0.3, chamferRadius: 0.03))
        anvil.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1),
            roughness: 0.45,
            metalness: 0.4
        )
        anvil.position.y = 0.7
        anvil.name = "htAnvilIron"
        anvil.castsShadow = true
        root.addChildNode(anvil)
        let horn = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.35))
        horn.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1),
            roughness: 0.45,
            metalness: 0.4
        )
        horn.eulerAngles.z = .pi / 2
        horn.position = SCNVector3(0.5, 0.7, 0)
        root.addChildNode(horn)
        return root
    }

    /// Soft coal / coke hopper.
    static func coalHopper(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCoalHopperGeo"
        let bin = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 0.7, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.5
        bin.castsShadow = true
        root.addChildNode(bin)
        let coal = SCNNode(geometry: SCNBox(width: 0.7, height: 0.25, length: 0.5, chamferRadius: 0.04))
        let c = Materials3D.matte(UIColor(red: 0.15, green: 0.14, blue: 0.13, alpha: 1), roughness: 0.97)
        c.diffuse.contents = TextureFactory3D.forgeCoal
        coal.geometry?.firstMaterial = c
        coal.position.y = 0.95
        coal.name = "htCoalFill"
        root.addChildNode(coal)
        let chute = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.4, chamferRadius: 0.01))
        chute.geometry?.firstMaterial = material
        chute.position = SCNVector3(0, 0.25, 0.45)
        chute.eulerAngles.x = 0.4
        root.addChildNode(chute)
        return root
    }

    /// Soft iron scrap pile.
    static func ironScrapPile() -> SCNNode {
        let root = SCNNode()
        root.name = "htIronScrapPile"
        let mound = SCNNode(geometry: SCNSphere(radius: 0.35))
        (mound.geometry as? SCNSphere)?.segmentCount = 12
        mound.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.35, blue: 0.32, alpha: 1),
            roughness: 0.65,
            metalness: 0.3
        )
        mound.scale = SCNVector3(1.3, 0.5, 1.1)
        mound.position.y = 0.15
        mound.name = "htScrapMound"
        mound.castsShadow = true
        root.addChildNode(mound)
        for i in 0..<5 {
            let bar = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.06, chamferRadius: 0.008))
            bar.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.38, green: 0.38, blue: 0.4, alpha: 1),
                roughness: 0.55,
                metalness: 0.35
            )
            bar.eulerAngles.y = Float(i) * 0.7
            bar.eulerAngles.z = Float(i % 3) * 0.2
            bar.position = SCNVector3(Float(i % 3) * 0.1 - 0.1, 0.25 + Float(i) * 0.04, Float(i % 2) * 0.08)
            bar.name = "htScrapBar-\(i)"
            root.addChildNode(bar)
        }
        return root
    }

    /// Soft horseshoe display rack.
    static func horseshoeDisplayRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHorseshoeRackGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.15, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let shoe = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
            shoe.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
                roughness: 0.5,
                metalness: 0.4
            )
            shoe.eulerAngles.x = .pi / 2
            shoe.position = SCNVector3(Float(i) * 0.22 - 0.33, -0.1, 0)
            shoe.name = "htShoe-\(i)"
            shoe.castsShadow = true
            root.addChildNode(shoe)
        }
        return root
    }

    /// Soft treadle grinding wheel.
    static func treadleGrindWheel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGrindWheelGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.4, chamferRadius: 0.015))
        frame.geometry?.firstMaterial = material
        frame.position.y = 0.5
        frame.castsShadow = true
        root.addChildNode(frame)
        let wheel = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.06))
        wheel.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.42, blue: 0.38, alpha: 1),
            roughness: 0.85
        )
        wheel.eulerAngles.z = .pi / 2
        wheel.position = SCNVector3(0, 0.75, 0)
        wheel.name = "htGrindStone"
        wheel.castsShadow = true
        root.addChildNode(wheel)
        let treadle = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.2, chamferRadius: 0.01))
        treadle.geometry?.firstMaterial = material
        treadle.position = SCNVector3(0, 0.1, 0.25)
        root.addChildNode(treadle)
        for xSign: Float in [-0.25, 0.25] {
            let leg = softCapsule(radius: 0.03, height: 0.55, material: material)
            leg.position = SCNVector3(xSign, 0.28, 0)
            root.addChildNode(leg)
        }
        return root
    }

    /// Soft rivet / nail bin.
    static func rivetBin(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRivetBin-\(index)"
        let bin = SCNNode(geometry: SCNBox(width: 0.28, height: 0.2, length: 0.22, chamferRadius: 0.015))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.1
        bin.castsShadow = true
        root.addChildNode(bin)
        let fill = SCNNode(geometry: SCNBox(width: 0.22, height: 0.08, length: 0.16, chamferRadius: 0.01))
        fill.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.6,
            metalness: 0.3
        )
        fill.position.y = 0.24
        fill.name = "htRivetFill"
        root.addChildNode(fill)
        return root
    }

    /// Soft flux / borax pot.
    static func fluxPot() -> SCNNode {
        let root = SCNNode()
        root.name = "htFluxPotGeo"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        pot.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.38, blue: 0.35, alpha: 1),
            roughness: 0.85
        )
        pot.position.y = 0.1
        pot.castsShadow = true
        root.addChildNode(pot)
        let flux = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.06))
        flux.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.85, blue: 0.8, alpha: 1),
            roughness: 0.9
        )
        flux.position.y = 0.22
        flux.name = "htFluxFill"
        root.addChildNode(flux)
        return root
    }

    /// Soft hardie / fuller tool set.
    static func hardieToolSet(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHardieToolSet"
        for i in 0..<3 {
            let handle = softCapsule(
                radius: 0.02,
                height: 0.35,
                material: Materials3D.wood(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1))
            )
            handle.position = SCNVector3(Float(i) * 0.12 - 0.12, 0.1, 0)
            handle.eulerAngles.z = .pi / 2.2
            root.addChildNode(handle)
            let head = SCNNode(geometry: SCNBox(width: 0.08, height: 0.06, length: 0.05, chamferRadius: 0.008))
            head.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1),
                roughness: 0.5,
                metalness: 0.4
            )
            head.position = SCNVector3(Float(i) * 0.12 - 0.12 + 0.18, 0.12, 0)
            head.name = "htHardieHead-\(i)"
            root.addChildNode(head)
        }
        return root
    }

    /// Soft forge smoke hood.
    static func forgeSmokeHood(material: SCNMaterial = Materials3D.matte(
        UIColor(red: 0.4, green: 0.38, blue: 0.35, alpha: 1),
        roughness: 0.8
    )) -> SCNNode {
        let root = SCNNode()
        root.name = "htForgeHoodGeo"
        let hood = SCNNode(geometry: SCNPyramid(width: 1.4, height: 0.7, length: 1.0))
        hood.geometry?.firstMaterial = material
        hood.castsShadow = true
        hood.name = "htHoodCone"
        root.addChildNode(hood)
        let flue = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.8))
        flue.geometry?.firstMaterial = material
        flue.position.y = 0.7
        root.addChildNode(flue)
        return root
    }

    /// Soft water cooling coil.
    static func waterCoolingCoil() -> SCNNode {
        let root = SCNNode()
        root.name = "htCoolingCoilGeo"
        for i in 0..<4 {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
            ring.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.45, green: 0.48, blue: 0.5, alpha: 1),
                roughness: 0.45,
                metalness: 0.35
            )
            ring.position.y = Float(i) * 0.08
            ring.name = "htCoilRing-\(i)"
            ring.castsShadow = true
            root.addChildNode(ring)
        }
        let stand = softCapsule(
            radius: 0.025,
            height: 0.5,
            material: Materials3D.matte(
                UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
                roughness: 0.7
            )
        )
        stand.position.y = 0.1
        root.addChildNode(stand)
        return root
    }

    /// Soft nail keg.
    static func nailKeg(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htNailKegGeo"
        let keg = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.55))
        (keg.geometry as? SCNCylinder)?.radialSegmentCount = 14
        keg.geometry?.firstMaterial = material
        keg.position.y = 0.28
        keg.castsShadow = true
        root.addChildNode(keg)
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.29, pipeRadius: 0.015))
        band.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.7
        )
        band.position.y = 0.4
        root.addChildNode(band)
        let nails = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.1))
        nails.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.6,
            metalness: 0.3
        )
        nails.position.y = 0.6
        nails.name = "htNailFill"
        root.addChildNode(nails)
        return root
    }

    /// Soft bermed root-cellar door.
    static func rootCellarDoor(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRootCellarDoorGeo"
        let berm = SCNNode(geometry: SCNSphere(radius: 1.4))
        (berm.geometry as? SCNSphere)?.segmentCount = 16
        berm.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.42, green: 0.38, blue: 0.3, alpha: 1),
            roughness: 0.97,
            map: TextureFactory3D.stonePavers
        )
        berm.scale = SCNVector3(1.4, 0.7, 1.0)
        berm.position.y = 0.5
        berm.name = "htEarthBerm"
        berm.castsShadow = true
        root.addChildNode(berm)
        let door = SCNNode(geometry: SCNBox(width: 0.9, height: 1.3, length: 0.1, chamferRadius: 0.02))
        door.geometry?.firstMaterial = material
        door.position = SCNVector3(0, 0.7, 1.0)
        door.name = "htCellarDoorPlank"
        door.castsShadow = true
        root.addChildNode(door)
        let latch = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.08, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.42, blue: 0.38, alpha: 1),
            roughness: 0.7
        )
        latch.position = SCNVector3(0.35, 0.7, 1.08)
        root.addChildNode(latch)
        return root
    }

    /// Soft root vegetable shelves.
    static func rootCellarShelves(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRootShelvesGeo"
        for tier in 0..<3 {
            let shelf = SCNNode(geometry: SCNBox(width: 1.6, height: 0.07, length: 0.4, chamferRadius: 0.012))
            shelf.geometry?.firstMaterial = material
            shelf.position.y = Float(tier) * 0.55 + 0.45
            shelf.castsShadow = true
            root.addChildNode(shelf)
            for i in 0..<3 {
                let veg = SCNNode(geometry: SCNSphere(radius: 0.08))
                veg.geometry?.firstMaterial = Materials3D.matte(
                    [
                        UIColor(red: 0.85, green: 0.55, blue: 0.25, alpha: 1),
                        UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1),
                        UIColor(red: 0.7, green: 0.45, blue: 0.2, alpha: 1),
                    ][(tier + i) % 3],
                    roughness: 0.95
                )
                veg.position = SCNVector3(Float(i) * 0.4 - 0.4, Float(tier) * 0.55 + 0.58, 0)
                veg.name = "htRootVeg-\(tier)-\(i)"
                root.addChildNode(veg)
            }
        }
        for xSign: Float in [-0.75, 0.75] {
            let post = softCapsule(radius: 0.04, height: 1.8, material: material)
            post.position = SCNVector3(xSign, 0.9, 0)
            root.addChildNode(post)
        }
        return root
    }

    /// Soft potato bin.
    static func potatoBin(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPotatoBin-\(index)"
        let bin = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.55, chamferRadius: 0.025))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.23
        bin.castsShadow = true
        root.addChildNode(bin)
        let potatoes = SCNNode(geometry: SCNBox(width: 0.55, height: 0.2, length: 0.4, chamferRadius: 0.03))
        potatoes.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.75, green: 0.65, blue: 0.4, alpha: 1),
            roughness: 0.96
        )
        potatoes.position.y = 0.5
        potatoes.name = "htPotatoFill"
        root.addChildNode(potatoes)
        return root
    }

    /// Soft preserve jar shelf.
    static func preserveJarShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPreserveJarShelf"
        let shelf = SCNNode(geometry: SCNBox(width: 1.1, height: 0.07, length: 0.28, chamferRadius: 0.012))
        shelf.geometry?.firstMaterial = material
        shelf.castsShadow = true
        root.addChildNode(shelf)
        let colors: [UIColor] = [
            UIColor(red: 0.55, green: 0.25, blue: 0.25, alpha: 0.85),
            UIColor(red: 0.45, green: 0.4, blue: 0.2, alpha: 0.85),
            UIColor(red: 0.35, green: 0.45, blue: 0.3, alpha: 0.85),
            UIColor(red: 0.6, green: 0.4, blue: 0.25, alpha: 0.85),
            UIColor(red: 0.5, green: 0.3, blue: 0.35, alpha: 0.85),
        ]
        for i in 0..<5 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.055, height: 0.16))
            let m = Materials3D.satin(colors[i], roughness: 0.2, metalness: 0.05)
            m.transparency = 0.75
            jar.geometry?.firstMaterial = m
            jar.position = SCNVector3(Float(i) * 0.2 - 0.4, 0.12, 0)
            jar.name = "htPreserveJar-\(i)"
            jar.castsShadow = true
            root.addChildNode(jar)
            let lid = SCNNode(geometry: SCNCylinder(radius: 0.058, height: 0.025))
            lid.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.5, green: 0.48, blue: 0.4, alpha: 1),
                roughness: 0.7
            )
            lid.position = SCNVector3(Float(i) * 0.2 - 0.4, 0.22, 0)
            root.addChildNode(lid)
        }
        return root
    }

    /// Soft carrot crate.
    static func carrotCrate(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCarrotCrate-\(index)"
        let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.3, length: 0.4, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material
        crate.position.y = 0.15
        crate.castsShadow = true
        root.addChildNode(crate)
        for i in 0..<4 {
            let carrot = softCapsule(
                radius: 0.025,
                height: 0.28,
                material: Materials3D.matte(
                    UIColor(red: 0.9, green: 0.5, blue: 0.2, alpha: 1),
                    roughness: 0.9
                )
            )
            carrot.eulerAngles.z = .pi / 2
            carrot.position = SCNVector3(Float(i) * 0.1 - 0.15, 0.35, 0)
            carrot.name = "htCarrot-\(i)"
            root.addChildNode(carrot)
        }
        return root
    }

    /// Soft hanging onion braid.
    static func onionBraid(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htOnionBraid-\(index)"
        let rope = softCapsule(
            radius: 0.015,
            height: 0.7,
            material: Materials3D.matte(
                UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1),
                roughness: 0.9
            )
        )
        rope.position.y = -0.35
        root.addChildNode(rope)
        for i in 0..<4 {
            let onion = SCNNode(geometry: SCNSphere(radius: 0.06))
            onion.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.75, green: 0.6, blue: 0.35, alpha: 1),
                roughness: 0.92
            )
            onion.position = SCNVector3(Float((i % 2) * 2 - 1) * 0.04, -0.15 - Float(i) * 0.14, 0)
            onion.name = "htOnion-\(i)"
            onion.castsShadow = true
            root.addChildNode(onion)
        }
        return root
    }

    /// Soft earth cooling vent.
    static func cellarCoolingVent(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCoolingVentGeo"
        let pipe = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.5))
        pipe.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.42, blue: 0.38, alpha: 1),
            roughness: 0.8
        )
        pipe.position.y = 0.25
        pipe.castsShadow = true
        root.addChildNode(pipe)
        let cap = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.35, chamferRadius: 0.01))
        cap.geometry?.firstMaterial = material
        cap.position.y = 0.55
        root.addChildNode(cap)
        return root
    }

    /// Soft stone steps into cellar.
    static func cellarStoneSteps() -> SCNNode {
        let root = SCNNode()
        root.name = "htCellarStepsGeo"
        for i in 0..<4 {
            let step = SCNNode(geometry: SCNBox(
                width: CGFloat(1.0 - Double(i) * 0.05),
                height: 0.15,
                length: 0.35,
                chamferRadius: 0.02
            ))
            step.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1),
                roughness: 0.92,
                map: TextureFactory3D.stonePavers
            )
            step.position = SCNVector3(0, Float(i) * 0.15 + 0.08, Float(i) * -0.3)
            step.name = "htCellarStep-\(i)"
            step.castsShadow = true
            root.addChildNode(step)
        }
        return root
    }

    /// Soft apple barrel.
    static func appleBarrel(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htAppleBarrel-\(index)"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.7))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 16
        barrel.geometry?.firstMaterial = material
        barrel.position.y = 0.35
        barrel.castsShadow = true
        root.addChildNode(barrel)
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.36, pipeRadius: 0.02))
        band.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.7
        )
        band.position.y = 0.5
        root.addChildNode(band)
        let apples = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.15))
        apples.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.7, green: 0.25, blue: 0.2, alpha: 1),
            roughness: 0.85
        )
        apples.position.y = 0.75
        apples.name = "htAppleFill"
        root.addChildNode(apples)
        return root
    }

    /// Soft burlap turnip sack.
    static func turnipSack(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htTurnipSack-\(index)"
        let sack = SCNNode(geometry: SCNSphere(radius: 0.22))
        (sack.geometry as? SCNSphere)?.segmentCount = 12
        sack.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.65, green: 0.58, blue: 0.4, alpha: 1),
            roughness: 0.95
        )
        sack.scale = SCNVector3(1.0, 1.2, 0.9)
        sack.position.y = 0.25
        sack.name = "htSackBody"
        sack.castsShadow = true
        root.addChildNode(sack)
        let cinch = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        cinch.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.35, blue: 0.25, alpha: 1),
            roughness: 0.9
        )
        cinch.position.y = 0.48
        cinch.eulerAngles.x = .pi / 2
        root.addChildNode(cinch)
        return root
    }

    /// Soft hanging cellar lantern.
    static func cellarLantern() -> SCNNode {
        let root = SCNNode()
        root.name = "htCellarLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.18, height: 0.28, length: 0.18, chamferRadius: 0.02))
        body.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1),
            roughness: 0.75
        )
        body.position.y = -0.2
        body.castsShadow = true
        root.addChildNode(body)
        let glow = SCNNode(geometry: SCNSphere(radius: 0.06))
        let g = SCNMaterial()
        g.lightingModel = .constant
        g.diffuse.contents = UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 0.7)
        g.transparency = 0.45
        g.blendMode = .add
        glow.geometry?.firstMaterial = g
        glow.position.y = -0.2
        glow.name = "htLanternGlow"
        glow.castsShadow = false
        root.addChildNode(glow)
        let hook = softCapsule(
            radius: 0.012,
            height: 0.25,
            material: Materials3D.matte(
                UIColor(red: 0.45, green: 0.45, blue: 0.42, alpha: 1),
                roughness: 0.7
            )
        )
        hook.position.y = 0.05
        root.addChildNode(hook)
        return root
    }

    /// Soft damp moss patch.
    static func cellarMossPatch(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htMoss-\(index)"
        let moss = SCNNode(geometry: SCNSphere(radius: CGFloat(0.12 + Double(index % 3) * 0.03)))
        (moss.geometry as? SCNSphere)?.segmentCount = 10
        moss.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.3, green: 0.45, blue: 0.28, alpha: 1),
            roughness: 0.98
        )
        moss.scale = SCNVector3(1.4, 0.25, 1.2)
        moss.position.y = 0.03
        moss.name = "htMossBody"
        moss.castsShadow = false
        root.addChildNode(moss)
        return root
    }

    /// Soft raised slatted corncrib.
    static func slattedCorncrib(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSlattedCorncrib"
        // Floor
        let floor = SCNNode(geometry: SCNBox(width: 2.4, height: 0.1, length: 1.8, chamferRadius: 0.02))
        floor.geometry?.firstMaterial = material
        floor.position.y = 0.7
        floor.castsShadow = true
        root.addChildNode(floor)
        // Slatted walls
        for side in 0..<4 {
            for i in 0..<6 {
                let slat = SCNNode(geometry: SCNBox(width: side % 2 == 0 ? 2.3 : 0.08, height: 0.08, length: side % 2 == 0 ? 0.08 : 1.7, chamferRadius: 0.01))
                slat.geometry?.firstMaterial = material
                let y = 0.9 + Float(i) * 0.22
                if side == 0 { slat.position = SCNVector3(0, y, 0.9) }
                else if side == 1 { slat.position = SCNVector3(0, y, -0.9) }
                else if side == 2 { slat.position = SCNVector3(1.15, y, 0) }
                else { slat.position = SCNVector3(-1.15, y, 0) }
                slat.name = "htCribSlat-\(side)-\(i)"
                slat.castsShadow = true
                root.addChildNode(slat)
            }
        }
        // Posts
        for sx: Float in [-1.1, 1.1] {
            for sz: Float in [-0.85, 0.85] {
                let post = softCapsule(radius: 0.06, height: 2.4, material: material)
                post.position = SCNVector3(sx, 1.2, sz)
                post.name = "htCribPost"
                root.addChildNode(post)
            }
        }
        // Roof
        let roof = SCNNode(geometry: SCNBox(width: 2.7, height: 0.1, length: 2.1, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.35, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        roof.position.y = 2.5
        roof.eulerAngles.x = 0.08
        roof.castsShadow = true
        roof.name = "htCribRoof"
        root.addChildNode(roof)
        // Corn fill
        let fill = SCNNode(geometry: SCNBox(width: 2.0, height: 0.9, length: 1.4, chamferRadius: 0.04))
        fill.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.7, blue: 0.25, alpha: 1),
            roughness: 0.95
        )
        fill.position.y = 1.25
        fill.name = "htCribCorn"
        root.addChildNode(fill)
        return root
    }

    /// Soft corn cob pile.
    static func cornCobPile(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htCobPile-\(index)"
        let mound = SCNNode(geometry: SCNSphere(radius: CGFloat(0.25 + Double(index % 3) * 0.05)))
        (mound.geometry as? SCNSphere)?.segmentCount = 12
        mound.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.82, green: 0.68, blue: 0.22, alpha: 1),
            roughness: 0.96
        )
        mound.scale = SCNVector3(1.2, 0.55, 1.0)
        mound.position.y = 0.12
        mound.name = "htCobMound"
        mound.castsShadow = true
        root.addChildNode(mound)
        for i in 0..<3 {
            let cob = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.22))
            cob.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.9, green: 0.75, blue: 0.3, alpha: 1),
                roughness: 0.95
            )
            cob.eulerAngles.z = .pi / 2 + Float(i) * 0.3
            cob.position = SCNVector3(Float(i) * 0.08 - 0.08, 0.22, Float(i % 2) * 0.05)
            cob.name = "htCobEar-\(i)"
            root.addChildNode(cob)
        }
        return root
    }

    /// Soft husk / chaff bin.
    static func huskBin(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHuskBin-\(index)"
        let bin = SCNNode(geometry: SCNBox(width: 0.65, height: 0.5, length: 0.55, chamferRadius: 0.025))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.25
        bin.castsShadow = true
        root.addChildNode(bin)
        let husk = SCNNode(geometry: SCNBox(width: 0.5, height: 0.18, length: 0.4, chamferRadius: 0.02))
        husk.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.7, green: 0.65, blue: 0.4, alpha: 1),
            roughness: 0.97
        )
        husk.position.y = 0.55
        husk.name = "htHuskFill"
        root.addChildNode(husk)
        return root
    }

    /// Soft grain scoop.
    static func grainScoop(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGrainScoopGeo"
        let bowl = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.28, chamferRadius: 0.02))
        bowl.geometry?.firstMaterial = material
        bowl.position.y = 0.1
        bowl.castsShadow = true
        root.addChildNode(bowl)
        let handle = softCapsule(radius: 0.025, height: 0.55, material: material)
        handle.position = SCNVector3(0, 0.12, -0.35)
        handle.eulerAngles.x = .pi / 2.5
        root.addChildNode(handle)
        return root
    }

    /// Soft crib ladder.
    static func cribLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCribLadderGeo"
        for xSign: Float in [-0.2, 0.2] {
            let rail = softCapsule(radius: 0.03, height: 2.2, material: material)
            rail.position = SCNVector3(xSign, 1.1, 0)
            root.addChildNode(rail)
        }
        for i in 0..<7 {
            let rung = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.05, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = material
            rung.position.y = Float(i) * 0.28 + 0.25
            rung.castsShadow = true
            root.addChildNode(rung)
        }
        return root
    }

    /// Soft crib mesh ventilation panel.
    static func cribMeshPanel() -> SCNNode {
        let root = SCNNode()
        root.name = "htCribMeshPanel"
        let frame = SCNNode(geometry: SCNBox(width: 1.0, height: 0.7, length: 0.06, chamferRadius: 0.01))
        frame.geometry?.firstMaterial = Materials3D.wood()
        frame.castsShadow = true
        root.addChildNode(frame)
        let mesh = SCNNode(geometry: SCNPlane(width: 0.85, height: 0.55))
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 0.45)
        m.roughness.contents = NSNumber(value: 0.7)
        m.metalness.contents = NSNumber(value: 0.2)
        m.isDoubleSided = true
        m.transparency = 0.55
        mesh.geometry?.firstMaterial = m
        mesh.position.z = 0.04
        mesh.name = "htMeshScreen"
        mesh.castsShadow = false
        root.addChildNode(mesh)
        return root
    }

    /// Soft corn shelling bench.
    static func shellingBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShellingBenchGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.5, chamferRadius: 0.015))
        top.geometry?.firstMaterial = material
        top.position.y = 0.75
        top.castsShadow = true
        root.addChildNode(top)
        for xSign: Float in [-0.5, 0.5] {
            for zSign: Float in [-0.18, 0.18] {
                let leg = softCapsule(radius: 0.035, height: 0.75, material: material)
                leg.position = SCNVector3(xSign, 0.375, zSign)
                root.addChildNode(leg)
            }
        }
        let sheller = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        sheller.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.75
        )
        sheller.position = SCNVector3(0.3, 0.9, 0)
        sheller.name = "htSheller"
        root.addChildNode(sheller)
        return root
    }

    /// Soft bushel basket of shelled corn.
    static func bushelBasket(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBushel-\(index)"
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.35))
        (basket.geometry as? SCNCylinder)?.radialSegmentCount = 14
        basket.geometry?.firstMaterial = material
        basket.position.y = 0.18
        basket.castsShadow = true
        root.addChildNode(basket)
        let corn = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.12))
        corn.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.88, green: 0.72, blue: 0.28, alpha: 1),
            roughness: 0.95
        )
        corn.position.y = 0.4
        corn.name = "htBushelCorn"
        root.addChildNode(corn)
        return root
    }

    /// Soft tied corn-stalk bundle.
    static func cornStalkBundle(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htStalkBundle-\(index)"
        for i in 0..<5 {
            let stalk = softCapsule(
                radius: 0.025,
                height: CGFloat(1.4 + Double(i % 3) * 0.15),
                material: Materials3D.matte(
                    UIColor(red: 0.55, green: 0.6, blue: 0.3, alpha: 1),
                    roughness: 0.95
                )
            )
            stalk.position = SCNVector3(Float(i) * 0.04 - 0.08, 0.75, Float((i % 2)) * 0.03)
            stalk.eulerAngles.z = Float(i - 2) * 0.05
            stalk.name = "htCornStalk-\(i)"
            root.addChildNode(stalk)
        }
        let tie = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.015))
        tie.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        tie.position.y = 0.9
        tie.eulerAngles.x = .pi / 2
        root.addChildNode(tie)
        return root
    }

    /// Soft metal rat-guard collar.
    static func cribRatGuard() -> SCNNode {
        let root = SCNNode()
        root.name = "htRatGuardGeo"
        let collar = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.04))
        collar.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.55, blue: 0.52, alpha: 1),
            roughness: 0.65
        )
        collar.name = "htGuardCollar"
        collar.castsShadow = true
        root.addChildNode(collar)
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.08, bottomRadius: 0.22, height: 0.12))
        cone.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.5, blue: 0.48, alpha: 1),
            roughness: 0.7
        )
        cone.position.y = 0.08
        root.addChildNode(cone)
        return root
    }

    /// Soft crib vent cupola.
    static func cribVentCupola(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCribCupolaGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.6, height: 0.35, length: 0.5, chamferRadius: 0.02))
        base.geometry?.firstMaterial = material
        base.castsShadow = true
        root.addChildNode(base)
        let cap = SCNNode(geometry: SCNPyramid(width: 0.75, height: 0.3, length: 0.65))
        cap.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.32, blue: 0.25, alpha: 1),
            roughness: 0.9
        )
        cap.position.y = 0.32
        root.addChildNode(cap)
        return root
    }

    /// Soft cob hand cart.
    static func cobHandCart(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCobCartGeo"
        let bed = SCNNode(geometry: SCNBox(width: 1.0, height: 0.12, length: 0.6, chamferRadius: 0.02))
        bed.geometry?.firstMaterial = material
        bed.position.y = 0.35
        bed.castsShadow = true
        root.addChildNode(bed)
        for xSign: Float in [-0.35, 0.35] {
            let wheel = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.06))
            wheel.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.3, green: 0.28, blue: 0.25, alpha: 1),
                roughness: 0.85
            )
            wheel.eulerAngles.z = .pi / 2
            wheel.position = SCNVector3(xSign, 0.18, 0)
            wheel.castsShadow = true
            root.addChildNode(wheel)
        }
        let handle = softCapsule(radius: 0.03, height: 0.7, material: material)
        handle.position = SCNVector3(0, 0.55, -0.45)
        handle.eulerAngles.x = 0.5
        root.addChildNode(handle)
        let load = SCNNode(geometry: SCNBox(width: 0.8, height: 0.25, length: 0.45, chamferRadius: 0.03))
        load.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.7, blue: 0.25, alpha: 1),
            roughness: 0.95
        )
        load.position.y = 0.55
        load.name = "htCartCob"
        root.addChildNode(load)
        return root
    }

    /// Soft beehive pottery kiln.
    static func potteryKiln() -> SCNNode {
        let root = SCNNode()
        root.name = "htPotteryKiln"
        let body = SCNNode(geometry: SCNSphere(radius: 0.9))
        (body.geometry as? SCNSphere)?.segmentCount = 18
        body.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.4, blue: 0.32, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        body.scale = SCNVector3(1, 0.85, 1)
        body.position.y = 0.75
        body.name = "htKilnBody"
        body.castsShadow = true
        root.addChildNode(body)
        let door = SCNNode(geometry: SCNBox(width: 0.5, height: 0.55, length: 0.08, chamferRadius: 0.02))
        door.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.3, green: 0.22, blue: 0.18, alpha: 1),
            roughness: 0.9
        )
        door.position = SCNVector3(0, 0.55, 0.85)
        root.addChildNode(door)
        let glow = SCNNode(geometry: SCNPlane(width: 0.35, height: 0.35))
        let g = SCNMaterial()
        g.lightingModel = .constant
        g.diffuse.contents = TextureFactory3D.forgeCoal
        g.transparency = 0.5
        g.blendMode = .add
        g.isDoubleSided = true
        glow.geometry?.firstMaterial = g
        glow.position = SCNVector3(0, 0.55, 0.9)
        glow.castsShadow = false
        glow.name = "htKilnGlow"
        root.addChildNode(glow)
        return root
    }

    /// Soft potter’s kick wheel.
    static func potterWheel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPotterWheelGeo"
        let seat = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.4, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material
        seat.position.y = 0.45
        seat.castsShadow = true
        root.addChildNode(seat)
        let fly = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.06))
        fly.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.85
        )
        fly.position.y = 0.15
        fly.name = "htWheelFly"
        root.addChildNode(fly)
        let head = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.04))
        head.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.5, blue: 0.45, alpha: 1),
            roughness: 0.9
        )
        head.position.y = 0.75
        head.name = "htWheelHead"
        root.addChildNode(head)
        let shaft = softCapsule(radius: 0.03, height: 0.7, material: material)
        shaft.position.y = 0.45
        root.addChildNode(shaft)
        return root
    }

    /// Soft clay slip bin.
    static func clayBin(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htClayBin-\(index)"
        let bin = SCNNode(geometry: SCNBox(width: 0.7, height: 0.55, length: 0.55, chamferRadius: 0.025))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.28
        bin.castsShadow = true
        root.addChildNode(bin)
        let clay = SCNNode(geometry: SCNBox(width: 0.55, height: 0.2, length: 0.4, chamferRadius: 0.02))
        clay.geometry?.firstMaterial = Materials3D.matte(
            [
                UIColor(red: 0.7, green: 0.55, blue: 0.4, alpha: 1),
                UIColor(red: 0.55, green: 0.5, blue: 0.48, alpha: 1),
                UIColor(red: 0.65, green: 0.6, blue: 0.55, alpha: 1),
            ][index % 3],
            roughness: 0.97
        )
        clay.position.y = 0.6
        clay.name = "htClayBody"
        root.addChildNode(clay)
        return root
    }

    /// Soft glaze jar shelf.
    static func glazeJarShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGlazeJarShelf"
        let shelf = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.28, chamferRadius: 0.012))
        shelf.geometry?.firstMaterial = material
        shelf.castsShadow = true
        root.addChildNode(shelf)
        let colors: [UIColor] = [
            UIColor(red: 0.3, green: 0.45, blue: 0.55, alpha: 1),
            UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1),
            UIColor(red: 0.4, green: 0.55, blue: 0.35, alpha: 1),
            UIColor(red: 0.7, green: 0.6, blue: 0.3, alpha: 1),
            UIColor(red: 0.45, green: 0.3, blue: 0.45, alpha: 1),
        ]
        for i in 0..<5 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.18))
            jar.geometry?.firstMaterial = Materials3D.satin(colors[i], roughness: 0.35, metalness: 0.1)
            jar.position = SCNVector3(Float(i) * 0.18 - 0.36, 0.13, 0)
            jar.name = "htGlazeJar-\(i)"
            jar.castsShadow = true
            root.addChildNode(jar)
        }
        return root
    }

    /// Soft ware drying shelf with pots.
    static func wareDryingShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWareDryingShelf"
        for tier in 0..<2 {
            let shelf = SCNNode(geometry: SCNBox(width: 1.4, height: 0.07, length: 0.4, chamferRadius: 0.012))
            shelf.geometry?.firstMaterial = material
            shelf.position.y = Float(tier) * 0.7 + 0.6
            shelf.castsShadow = true
            root.addChildNode(shelf)
            for i in 0..<3 {
                let pot = greenwarePot(index: tier * 3 + i)
                pot.position = SCNVector3(Float(i) * 0.4 - 0.4, Float(tier) * 0.7 + 0.75, 0)
                root.addChildNode(pot)
            }
        }
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.04, height: 1.5, material: material)
            post.position = SCNVector3(xSign * 0.65, 0.75, 0)
            root.addChildNode(post)
        }
        return root
    }

    /// Soft greenware pot.
    static func greenwarePot(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htGreenware-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.1 + Double(index % 3) * 0.02), height: 0.22))
        (pot.geometry as? SCNCylinder)?.radialSegmentCount = 14
        pot.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.72, green: 0.65, blue: 0.55, alpha: 1),
            roughness: 0.97
        )
        pot.position.y = 0.11
        pot.name = "htWareClay"
        pot.castsShadow = true
        root.addChildNode(pot)
        return root
    }


    /// Soft slip decorating cup.
    static func slipCup(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htSlipCup-\(index)"
        let cup = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.1))
        (cup.geometry as? SCNCylinder)?.radialSegmentCount = 12
        let colors: [UIColor] = [
            UIColor(red: 0.35, green: 0.45, blue: 0.55, alpha: 1),
            UIColor(red: 0.7, green: 0.55, blue: 0.35, alpha: 1),
            UIColor(red: 0.45, green: 0.55, blue: 0.35, alpha: 1),
            UIColor(red: 0.55, green: 0.35, blue: 0.4, alpha: 1),
        ]
        cup.geometry?.firstMaterial = Materials3D.satin(colors[index % 4], roughness: 0.4, metalness: 0.08)
        cup.position.y = 0.05
        cup.name = "htSlipCupBody"
        cup.castsShadow = true
        root.addChildNode(cup)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.055, pipeRadius: 0.008))
        rim.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.82, blue: 0.75, alpha: 1),
            roughness: 0.9
        )
        rim.position.y = 0.1
        root.addChildNode(rim)
        return root
    }

    /// Soft wheel bat stack.
    static func wheelBatStack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWheelBatStack"
        for i in 0..<5 {
            let bat = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.025))
            bat.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.75, green: 0.7, blue: 0.62, alpha: 1),
                roughness: 0.92
            )
            bat.position.y = Float(i) * 0.04 + 0.02
            bat.name = "htWheelBat-\(i)"
            bat.castsShadow = true
            root.addChildNode(bat)
        }
        let stand = SCNNode(geometry: SCNBox(width: 0.15, height: 0.35, length: 0.15, chamferRadius: 0.01))
        stand.geometry?.firstMaterial = material
        stand.position.y = 0.18
        root.addChildNode(stand)
        return root
    }

    /// Soft clay tool rack (ribs, needles, wires).
    static func clayToolRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htClayToolRack"
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.2, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<5 {
            let handle = softCapsule(radius: 0.012, height: 0.22, material: Materials3D.wood(
                UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1)
            ))
            handle.position = SCNVector3(Float(i) * 0.12 - 0.24, 0.12, 0)
            handle.eulerAngles.z = .pi / 2
            handle.name = "htClayTool-\(i)"
            root.addChildNode(handle)
            let tip = SCNNode(geometry: SCNCone(topRadius: 0.002, bottomRadius: 0.01, height: 0.08))
            tip.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                roughness: 0.7
            )
            tip.position = SCNVector3(Float(i) * 0.12 - 0.24 + 0.12, 0.12, 0)
            tip.eulerAngles.z = .pi / 2
            tip.castsShadow = false
            root.addChildNode(tip)
        }
        return root
    }

    /// Soft bisque-fired pot.
    static func bisquePot(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htBisque-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(
            radius: CGFloat(0.09 + Double(index % 3) * 0.015),
            height: CGFloat(0.18 + Double(index % 2) * 0.05)
        ))
        (pot.geometry as? SCNCylinder)?.radialSegmentCount = 14
        pot.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.88, green: 0.84, blue: 0.78, alpha: 1),
            roughness: 0.96
        )
        pot.position.y = 0.1
        pot.name = "htBisqueClay"
        pot.castsShadow = true
        root.addChildNode(pot)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.085, pipeRadius: 0.012))
        rim.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.9, green: 0.86, blue: 0.8, alpha: 1),
            roughness: 0.95
        )
        rim.position.y = 0.2
        root.addChildNode(rim)
        return root
    }

    /// Soft hand pug mill / clay mixer.
    static func pugMill(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPugMillGeo"
        let trough = SCNNode(geometry: SCNBox(width: 1.0, height: 0.45, length: 0.5, chamferRadius: 0.03))
        trough.geometry?.firstMaterial = material
        trough.position.y = 0.4
        trough.castsShadow = true
        trough.name = "htPugTrough"
        root.addChildNode(trough)
        let auger = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.9))
        auger.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.75
        )
        auger.eulerAngles.z = .pi / 2
        auger.position = SCNVector3(0, 0.55, 0)
        auger.name = "htPugAuger"
        root.addChildNode(auger)
        let clay = SCNNode(geometry: SCNBox(width: 0.7, height: 0.15, length: 0.35, chamferRadius: 0.02))
        clay.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.65, green: 0.5, blue: 0.38, alpha: 1),
            roughness: 0.97
        )
        clay.position = SCNVector3(0, 0.55, 0)
        clay.name = "htPugClay"
        root.addChildNode(clay)
        let crank = softCapsule(radius: 0.025, height: 0.35, material: material)
        crank.position = SCNVector3(0.55, 0.55, 0.15)
        crank.eulerAngles.x = .pi / 4
        root.addChildNode(crank)
        let legL = softCapsule(radius: 0.04, height: 0.4, material: material)
        legL.position = SCNVector3(-0.35, 0.2, 0.15)
        root.addChildNode(legL)
        let legR = softCapsule(radius: 0.04, height: 0.4, material: material)
        legR.position = SCNVector3(0.35, 0.2, -0.15)
        root.addChildNode(legR)
        return root
    }

    /// Soft sawbuck X-frame.
    static func sawbuck(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSawbuckGeo"
        for xSign: Float in [-1, 1] {
            let legA = softCapsule(radius: 0.04, height: 1.2, material: material)
            legA.eulerAngles.z = xSign * 0.5
            legA.position = SCNVector3(xSign * 0.2, 0.5, 0.2)
            root.addChildNode(legA)
            let legB = softCapsule(radius: 0.04, height: 1.2, material: material)
            legB.eulerAngles.z = -xSign * 0.5
            legB.position = SCNVector3(xSign * 0.2, 0.5, -0.2)
            root.addChildNode(legB)
        }
        let log = mossyLog(length: 1.8)
        log.position.y = 0.85
        root.addChildNode(log)
        return root
    }

    /// Soft stacked plank pile.
    static func plankStack(count: Int = 5, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPlankStack"
        for i in 0..<max(1, count) {
            let plank = SCNNode(geometry: SCNBox(width: 1.6, height: 0.06, length: 0.25, chamferRadius: 0.01))
            plank.geometry?.firstMaterial = material
            plank.position.y = Float(i) * 0.08
            plank.eulerAngles.y = Float(i % 2) * 0.05
            plank.castsShadow = true
            plank.name = "htPlank-\(i)"
            root.addChildNode(plank)
        }
        return root
    }

    /// Soft axe / maul rack.
    static func axeRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htAxeRackGeo"
        let post = fencePost(height: 1.3, material: material)
        root.addChildNode(post)
        for i in 0..<3 {
            let handle = softCapsule(radius: 0.025, height: 0.8, material: material)
            handle.position = SCNVector3(0.15 + Float(i) * 0.1, 0.9, 0)
            handle.eulerAngles.z = 0.35
            root.addChildNode(handle)
            let head = SCNNode(geometry: SCNBox(width: 0.18, height: 0.1, length: 0.04, chamferRadius: 0.01))
            head.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.4,
                metalness: 0.55
            )
            head.position = SCNVector3(0.35 + Float(i) * 0.1, 1.2, 0)
            head.name = "htAxeBlade-\(i)"
            root.addChildNode(head)
        }
        return root
    }

    /// Soft log cart with wheels.
    static func logCart(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htLogCartGeo"
        let bed = SCNNode(geometry: SCNBox(width: 2.0, height: 0.2, length: 1.0, chamferRadius: 0.03))
        bed.geometry?.firstMaterial = material
        bed.position.y = 0.55
        bed.castsShadow = true
        root.addChildNode(bed)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.04))
                wheel.geometry?.firstMaterial = Materials3D.wood()
                wheel.eulerAngles.y = .pi / 2
                wheel.position = SCNVector3(xSign * 0.7, 0.28, zSign * 0.55)
                wheel.name = "htCartWheel"
                root.addChildNode(wheel)
            }
        }
        let log = mossyLog(length: 1.6)
        log.position.y = 0.85
        root.addChildNode(log)
        return root
    }

    /// Soft lumber measuring stick.
    static func measuringStick(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMeasuringStick"
        let stick = softCapsule(radius: 0.03, height: 2.0, material: material)
        stick.eulerAngles.z = .pi / 2
        stick.position.y = 0.1
        root.addChildNode(stick)
        for i in 0..<5 {
            let mark = SCNNode(geometry: SCNBox(width: 0.02, height: 0.08, length: 0.02, chamferRadius: 0.002))
            mark.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.25, green: 0.2, blue: 0.15, alpha: 1),
                roughness: 0.9
            )
            mark.position = SCNVector3(Float(i) * 0.4 - 0.8, 0.15, 0)
            root.addChildNode(mark)
        }
        return root
    }

    /// Soft timber cradle for round logs.
    static func timberCradle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTimberCradle"
        for xSign: Float in [-1, 1] {
            let rail = softRailBar(length: 2.5, radius: 0.06, material: material)
            rail.eulerAngles.z = xSign * 0.35
            rail.position = SCNVector3(0, 0.35, xSign * 0.4)
            root.addChildNode(rail)
        }
        for i in 0..<3 {
            let log = mossyLog(length: 2.0)
            log.position = SCNVector3(0, 0.45 + Float(i) * 0.35, 0)
            root.addChildNode(log)
        }
        return root
    }

    /// Soft ash / ember pit ring.
    static func ashPit() -> SCNNode {
        let root = SCNNode()
        root.name = "htAshPitGeo"
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let rock = chunkyRock(radius: 0.15)
            rock.position = SCNVector3(cos(a) * 0.45, 0, sin(a) * 0.45)
            root.addChildNode(rock)
        }
        let ash = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.04))
        ash.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.35, green: 0.32, blue: 0.3, alpha: 1),
            roughness: 0.98
        )
        ash.position.y = 0.02
        ash.name = "htAshBed"
        root.addChildNode(ash)
        return root
    }

    /// Soft outdoor meat-hook rail.
    static func meatHookRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMeatHookRail"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 2.0, material: material)
            post.position = SCNVector3(xSign * 1.0, 1.0, 0)
            root.addChildNode(post)
        }
        let bar = softRailBar(length: 2.2, radius: 0.04, material: material)
        bar.position.y = 1.9
        root.addChildNode(bar)
        for i in 0..<4 {
            let hook = softCapsule(
                radius: 0.015,
                height: 0.3,
                material: Materials3D.satin(
                    UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                    roughness: 0.45,
                    metalness: 0.5
                )
            )
            hook.position = SCNVector3(Float(i) * 0.45 - 0.67, 1.65, 0)
            hook.name = "htMeatHook-\(i)"
            root.addChildNode(hook)
        }
        return root
    }

    /// Soft smokehouse shed.
    static func smokeShed(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSmokeShedGeo"
        let body = SCNNode(geometry: SCNBox(width: 2.8, height: 2.4, length: 2.2, chamferRadius: 0.04))
        body.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.32, blue: 0.25, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.barnSiding
        )
        body.position.y = 1.2
        body.castsShadow = true
        root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 3.1, height: 0.1, length: 2.5, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.35, green: 0.3, blue: 0.25, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 2.5
        roof.castsShadow = true
        root.addChildNode(roof)
        let door = doorFrame(width: 1.0, height: 1.6, material: material)
        door.position = SCNVector3(0, 0, 1.15)
        root.addChildNode(door)
        return root
    }

    /// Soft hanging smoke rack with hooks.
    static func smokeRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSmokeRackGeo"
        let bar = softRailBar(length: 0.9, radius: 0.03, material: material)
        root.addChildNode(bar)
        for i in 0..<3 {
            let hook = softCapsule(
                radius: 0.012,
                height: 0.25,
                material: Materials3D.satin(
                    UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                    roughness: 0.45,
                    metalness: 0.5
                )
            )
            hook.position = SCNVector3(Float(i) * 0.25 - 0.25, -0.2, 0)
            hook.name = "htSmokeHook-\(i)"
            root.addChildNode(hook)
        }
        return root
    }

    /// Soft cream separator.
    static func creamSeparator() -> SCNNode {
        let root = SCNNode()
        root.name = "htCreamSeparator"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.4))
        bowl.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.7, green: 0.72, blue: 0.74, alpha: 1),
            roughness: 0.4,
            metalness: 0.55
        )
        bowl.position.y = 0.9
        bowl.name = "htSepMetal"
        bowl.castsShadow = true
        root.addChildNode(bowl)
        let stand = softCapsule(radius: 0.05, height: 0.8, material: Materials3D.wood())
        stand.position.y = 0.4
        root.addChildNode(stand)
        let crank = softRailBar(length: 0.4, radius: 0.02, material: Materials3D.satin(
            UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
            roughness: 0.45,
            metalness: 0.5
        ))
        crank.position = SCNVector3(0.3, 1.0, 0)
        root.addChildNode(crank)
        return root
    }

    /// Soft cheese press.
    static func cheesePress(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCheesePressGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.7, height: 0.15, length: 0.7, chamferRadius: 0.02))
        base.geometry?.firstMaterial = material
        base.position.y = 0.4
        base.castsShadow = true
        root.addChildNode(base)
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.04, height: 0.9, material: material)
            post.position = SCNVector3(xSign * 0.25, 0.85, 0)
            root.addChildNode(post)
        }
        let beam = softRailBar(length: 0.7, radius: 0.04, material: material)
        beam.position.y = 1.3
        root.addChildNode(beam)
        let weight = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.2))
        weight.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.85
        )
        weight.position.y = 1.0
        weight.name = "htPressWeight"
        root.addChildNode(weight)
        return root
    }

    /// Soft butter churn.
    static func butterChurn(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htButterChurn"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.7))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 14
        barrel.geometry?.firstMaterial = material
        barrel.position.y = 0.45
        barrel.castsShadow = true
        root.addChildNode(barrel)
        let dasher = softCapsule(radius: 0.025, height: 1.0, material: material)
        dasher.position.y = 1.0
        root.addChildNode(dasher)
        let handle = softRailBar(length: 0.35, radius: 0.02, material: material)
        handle.position = SCNVector3(0.15, 1.4, 0)
        root.addChildNode(handle)
        return root
    }

    /// Soft three-leg milking stool.
    static func milkingStool(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMilkingStool"
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.06))
        seat.geometry?.firstMaterial = material
        seat.position.y = 0.4
        seat.castsShadow = true
        root.addChildNode(seat)
        for i in 0..<3 {
            let a = Float(i) / 3 * .pi * 2
            let leg = softCapsule(radius: 0.025, height: 0.4, material: material)
            leg.position = SCNVector3(cos(a) * 0.15, 0.2, sin(a) * 0.15)
            root.addChildNode(leg)
        }
        return root
    }

    /// Soft dairy wash sink.
    static func dairyWashSink(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDairyWashSink"
        let stand = SCNNode(geometry: SCNBox(width: 0.9, height: 0.1, length: 0.55, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = material
        stand.position.y = 0.85
        stand.castsShadow = true
        root.addChildNode(stand)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 0.85, material: material)
            leg.position = SCNVector3(xSign * 0.35, 0.42, 0)
            root.addChildNode(leg)
        }
        let basin = SCNNode(geometry: SCNBox(width: 0.7, height: 0.2, length: 0.4, chamferRadius: 0.03))
        basin.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.7, green: 0.72, blue: 0.74, alpha: 1),
            roughness: 0.4,
            metalness: 0.5
        )
        basin.position.y = 1.0
        basin.name = "htSinkMetal"
        root.addChildNode(basin)
        return root
    }

    /// Soft vine row with wire and foliage puffs.
    static func vineRow(length: Int = 6, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htVineRow"
        let wire = softRailBar(length: CGFloat(length) * 1.1, radius: 0.015, material: Materials3D.rope())
        wire.position.y = 1.0
        root.addChildNode(wire)
        for i in 0..<length {
            let post = softCapsule(radius: 0.04, height: 1.3, material: material)
            post.position = SCNVector3(Float(i) * 1.1 - Float(length) * 0.55, 0.65, 0)
            root.addChildNode(post)
            let leaf = foliagePuff(
                radius: 0.28 + Float(i % 2) * 0.06,
                material: Materials3D.foliage(RanchPalette.meadowLit)
            )
            leaf.position = SCNVector3(Float(i) * 1.1 - Float(length) * 0.55, 1.1, 0.1)
            leaf.name = "htVineFoliage-\(i)"
            root.addChildNode(leaf)
        }
        return root
    }

    /// Soft vine end post with guy.
    static func vineEndPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htVineEndPost"
        let post = softCapsule(radius: 0.06, height: 1.5, material: material)
        post.position.y = 0.75
        post.eulerAngles.z = 0.25
        root.addChildNode(post)
        let guy = softCapsule(radius: 0.015, height: 1.2, material: Materials3D.rope())
        guy.eulerAngles.z = -0.5
        guy.position = SCNVector3(0.3, 0.4, 0)
        root.addChildNode(guy)
        return root
    }

    /// Soft grape cluster.
    static func grapeCluster() -> SCNNode {
        let root = SCNNode()
        root.name = "htGrapeCluster"
        let color = UIColor(red: 0.45, green: 0.2, blue: 0.4, alpha: 1)
        for i in 0..<5 {
            let berry = SCNNode(geometry: SCNSphere(radius: 0.05))
            berry.geometry?.firstMaterial = Materials3D.satin(color, roughness: 0.55, metalness: 0.05)
            berry.position = SCNVector3(
                Float(i % 3) * 0.06 - 0.06,
                -Float(i / 3) * 0.08,
                Float((i * 2) % 3) * 0.04
            )
            berry.name = "htGrape-\(i)"
            root.addChildNode(berry)
        }
        return root
    }

    /// Soft basket wine press.
    static func winePress(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWinePress"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.3))
        base.geometry?.firstMaterial = material
        base.position.y = 0.4
        base.castsShadow = true
        root.addChildNode(base)
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.7))
        (basket.geometry as? SCNCylinder)?.radialSegmentCount = 16
        basket.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.6, green: 0.45, blue: 0.3, alpha: 1),
            roughness: 0.9
        )
        basket.position.y = 0.95
        basket.name = "htPressBasket"
        basket.castsShadow = true
        root.addChildNode(basket)
        let screw = softCapsule(radius: 0.04, height: 1.2, material: Materials3D.satin(
            UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
            roughness: 0.45,
            metalness: 0.5
        ))
        screw.position.y = 1.6
        screw.name = "htPressMetal"
        root.addChildNode(screw)
        return root
    }

    /// Soft wine barrel on side.
    static func wineBarrel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWineBarrel"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.8))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 16
        barrel.geometry?.firstMaterial = material
        barrel.eulerAngles.z = .pi / 2
        barrel.position.y = 0.35
        barrel.castsShadow = true
        barrel.name = "htBarrelBody"
        root.addChildNode(barrel)
        return root
    }

    /// Soft stacked bee hive.
    static func beeHive(tiers: Int = 2, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBeeHive"
        for t in 0..<max(1, tiers) {
            let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.28, length: 0.7, chamferRadius: 0.02))
            box.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.75, green: 0.65, blue: 0.4, alpha: 1),
                roughness: 0.88
            )
            box.position.y = Float(t) * 0.3 + 0.2
            box.castsShadow = true
            box.name = "htHiveTier-\(t)"
            root.addChildNode(box)
        }
        let lid = SCNNode(geometry: SCNBox(width: 0.6, height: 0.08, length: 0.75, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material
        lid.position.y = Float(max(1, tiers)) * 0.3 + 0.15
        lid.castsShadow = true
        root.addChildNode(lid)
        return root
    }

    /// Soft bee smoker.
    static func beeSmoker() -> SCNNode {
        let root = SCNNode()
        root.name = "htBeeSmokerGeo"
        let can = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.35))
        can.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.5,
            metalness: 0.5
        )
        can.position.y = 0.25
        can.name = "htSmokerMetal"
        can.castsShadow = true
        root.addChildNode(can)
        let spout = softCapsule(
            radius: 0.03,
            height: 0.25,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.5,
                metalness: 0.5
            )
        )
        spout.eulerAngles.z = 0.6
        spout.position = SCNVector3(0.15, 0.4, 0)
        root.addChildNode(spout)
        let bellows = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.15, chamferRadius: 0.02))
        bellows.geometry?.firstMaterial = Materials3D.leather()
        bellows.position = SCNVector3(-0.15, 0.2, 0)
        root.addChildNode(bellows)
        return root
    }

    /// Soft veil peg post.
    static func veilPegPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htVeilPegPost"
        let post = softCapsule(radius: 0.05, height: 1.6, material: material)
        post.position.y = 0.8
        root.addChildNode(post)
        let veil = ribbonCard(
            width: 0.5,
            height: 0.7,
            material: Materials3D.fabric(UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 0.8))
        )
        veil.position = SCNVector3(0.2, 1.2, 0)
        veil.name = "htVeilFabric"
        root.addChildNode(veil)
        return root
    }

    /// Soft honey jar shelf.
    static func honeyJarShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHoneyJarShelf"
        let shelf = SCNNode(geometry: SCNBox(width: 0.9, height: 0.07, length: 0.28, chamferRadius: 0.012))
        shelf.geometry?.firstMaterial = material
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<4 {
            let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.16))
            let m = SCNMaterial()
            m.lightingModel = .physicallyBased
            m.diffuse.contents = TextureFactory3D.honeyJar
            m.roughness.contents = NSNumber(value: 0.3)
            m.transparency = 0.4
            jar.geometry?.firstMaterial = m
            jar.position = SCNVector3(Float(i) * 0.2 - 0.3, 0.12, 0)
            jar.name = "htHoneyJar-\(i)"
            jar.castsShadow = true
            root.addChildNode(jar)
        }
        return root
    }

    /// Soft bee water bath with pebbles.
    static func beeBath() -> SCNNode {
        let root = SCNNode()
        root.name = "htBeeBathGeo"
        let dish = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.06))
        dish.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.5, blue: 0.45, alpha: 1),
            roughness: 0.9
        )
        dish.position.y = 0.03
        dish.castsShadow = true
        root.addChildNode(dish)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.02))
        let w = SCNMaterial()
        w.lightingModel = .physicallyBased
        w.diffuse.contents = UIColor(red: 0.45, green: 0.7, blue: 0.85, alpha: 0.6)
        w.roughness.contents = NSNumber(value: 0.15)
        w.transparency = 0.5
        water.geometry?.firstMaterial = w
        water.position.y = 0.06
        root.addChildNode(water)
        return root
    }

    /// Soft beach boat shed.
    static func boatShed(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBoatShedGeo"
        let body = SCNNode(geometry: SCNBox(width: 3.5, height: 2.2, length: 2.8, chamferRadius: 0.04))
        body.geometry?.firstMaterial = material
        body.position.y = 1.1
        body.castsShadow = true
        root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 3.8, height: 0.1, length: 3.1, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.45, blue: 0.5, alpha: 1),
            roughness: 0.9,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 2.3
        roof.eulerAngles.x = -0.08
        roof.castsShadow = true
        root.addChildNode(roof)
        return root
    }

    /// Soft beached skiff hull.
    static func beachSkiff(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBeachSkiff"
        let hull = SCNNode(geometry: SCNBox(width: 2.8, height: 0.4, length: 1.0, chamferRadius: 0.08))
        hull.geometry?.firstMaterial = material
        hull.position.y = 0.25
        hull.castsShadow = true
        hull.name = "htSkiffHull"
        root.addChildNode(hull)
        let bow = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.45, height: 0.7))
        bow.geometry?.firstMaterial = material
        bow.eulerAngles.z = -.pi / 2
        bow.position = SCNVector3(1.6, 0.25, 0)
        root.addChildNode(bow)
        return root
    }

    /// Soft oar rack.
    static func oarRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htOarRackGeo"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 1.6, material: material)
            post.position = SCNVector3(xSign * 0.5, 0.8, 0)
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let oar = softCapsule(radius: 0.025, height: 2.2, material: material)
            oar.eulerAngles.z = .pi / 2
            oar.position = SCNVector3(0, 0.5 + Float(i) * 0.35, 0.1)
            oar.name = "htOar-\(i)"
            root.addChildNode(oar)
        }
        return root
    }

    /// Soft dock pile.
    static func dockPile(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDockPile"
        let pile = softCapsule(radius: 0.12, height: 1.4, material: material)
        pile.position.y = 0.5
        pile.castsShadow = true
        root.addChildNode(pile)
        return root
    }

    /// Soft life ring.
    static func lifeRing() -> SCNNode {
        let root = SCNNode()
        root.name = "htLifeRing"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.28, pipeRadius: 0.06))
        ring.geometry?.firstMaterial = Materials3D.fabric(
            UIColor(red: 0.85, green: 0.35, blue: 0.25, alpha: 1)
        )
        ring.name = "htLifeRingBody"
        ring.castsShadow = true
        root.addChildNode(ring)
        return root
    }

    /// Soft rope coil.
    static func ropeCoil() -> SCNNode {
        let root = SCNNode()
        root.name = "htRopeCoil"
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.05))
        coil.geometry?.firstMaterial = Materials3D.rope()
        coil.eulerAngles.x = .pi / 2
        coil.name = "htRopeCoilBody"
        coil.castsShadow = true
        root.addChildNode(coil)
        return root
    }

    /// Soft net drying rack.
    static func netDryingRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htNetDryingRack"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 1.8, material: material)
            post.position = SCNVector3(xSign * 1.2, 0.9, 0)
            root.addChildNode(post)
        }
        let bar = softRailBar(length: 2.5, radius: 0.04, material: material)
        bar.position.y = 1.7
        root.addChildNode(bar)
        let net = ribbonCard(
            width: 2.2,
            height: 1.2,
            material: Materials3D.fabric(UIColor(red: 0.55, green: 0.6, blue: 0.65, alpha: 0.7))
        )
        net.position = SCNVector3(0, 1.0, 0.05)
        net.name = "htNetFabric"
        root.addChildNode(net)
        return root
    }

    /// Soft coach-house double bay doors.
    static func coachBayDoors(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCoachBayDoorsGeo"
        for xSign: Float in [-1, 1] {
            let door = SCNNode(geometry: SCNBox(width: 1.6, height: 2.8, length: 0.1, chamferRadius: 0.02))
            let mat = material
            mat.diffuse.contents = TextureFactory3D.barnLoftDoor
            door.geometry?.firstMaterial = mat
            door.position = SCNVector3(xSign * 0.85, 1.4, 0)
            door.castsShadow = true
            door.name = "htBayDoor-\(xSign > 0 ? 1 : 0)"
            root.addChildNode(door)
        }
        let lintel = softRailBar(length: 3.5, radius: 0.06, material: material)
        lintel.position.y = 2.9
        root.addChildNode(lintel)
        return root
    }

    /// Soft coach-house clock face.
    static func coachClock() -> SCNNode {
        let root = SCNNode()
        root.name = "htCoachClockGeo"
        let face = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.08))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.clockFace
        m.roughness.contents = NSNumber(value: 0.7)
        face.geometry?.firstMaterial = m
        face.eulerAngles.x = .pi / 2
        face.name = "htClockFace"
        face.castsShadow = true
        root.addChildNode(face)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.48, pipeRadius: 0.03))
        rim.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1),
            roughness: 0.5,
            metalness: 0.3
        )
        rim.eulerAngles.x = .pi / 2
        rim.name = "htClockMetal"
        root.addChildNode(rim)
        return root
    }

    /// Soft earth-bermed ice-house shell.
    static func iceHouseShell(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htIceHouseShell"
        let body = SCNNode(geometry: SCNBox(width: 3.0, height: 1.8, length: 2.4, chamferRadius: 0.05))
        body.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.5, blue: 0.42, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        body.position.y = 0.7
        body.castsShadow = true
        root.addChildNode(body)
        let berm = hillMound(radius: 2.2, heightScale: 0.45)
        berm.position = SCNVector3(0, 0, -0.5)
        root.addChildNode(berm)
        let door = doorFrame(width: 1.0, height: 1.4, material: material)
        door.position = SCNVector3(0, 0, 1.25)
        root.addChildNode(door)
        return root
    }

    /// Soft translucent ice block.
    static func iceBlock() -> SCNNode {
        let root = SCNNode()
        root.name = "htIceBlock"
        let block = SCNNode(geometry: SCNBox(width: 0.45, height: 0.35, length: 0.35, chamferRadius: 0.02))
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = TextureFactory3D.iceBlock
        m.transparency = 0.55
        m.roughness.contents = NSNumber(value: 0.2)
        m.metalness.contents = NSNumber(value: 0.05)
        m.isDoubleSided = true
        block.geometry?.firstMaterial = m
        block.name = "htIceBlockBody"
        block.castsShadow = false
        root.addChildNode(block)
        return root
    }

    /// Soft sawdust insulation bin.
    static func sawdustBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSawdustBin"
        let bin = SCNNode(geometry: SCNBox(width: 0.8, height: 0.6, length: 0.6, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.3
        bin.castsShadow = true
        root.addChildNode(bin)
        let dust = SCNNode(geometry: SCNBox(width: 0.7, height: 0.15, length: 0.5, chamferRadius: 0.02))
        dust.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.75, green: 0.68, blue: 0.5, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.sawdust
        )
        dust.position.y = 0.65
        dust.name = "htSawdust"
        root.addChildNode(dust)
        return root
    }

    /// Soft ice load ramp.
    static func iceLoadRamp(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htIceLoadRamp"
        let ramp = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 2.2, chamferRadius: 0.02))
        ramp.geometry?.firstMaterial = material
        ramp.eulerAngles.x = -0.25
        ramp.position.y = 0.35
        ramp.castsShadow = true
        root.addChildNode(ramp)
        for xSign: Float in [-1, 1] {
            let rail = softRailBar(length: 2.0, radius: 0.03, material: material)
            rail.eulerAngles.x = -0.25
            rail.position = SCNVector3(xSign * 0.65, 0.55, 0)
            root.addChildNode(rail)
        }
        return root
    }

    /// Soft heavy door latch.
    static func heavyDoorLatch() -> SCNNode {
        let root = SCNNode()
        root.name = "htHeavyDoorLatch"
        let plate = SCNNode(geometry: SCNBox(width: 0.25, height: 0.15, length: 0.04, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.45,
            metalness: 0.55
        )
        plate.name = "htLatchMetal"
        plate.castsShadow = true
        root.addChildNode(plate)
        let bar = softCapsule(
            radius: 0.02,
            height: 0.35,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.45,
                metalness: 0.55
            )
        )
        bar.eulerAngles.z = .pi / 2
        bar.position = SCNVector3(0.15, 0, 0.05)
        root.addChildNode(bar)
        return root
    }

    /// Soft chapel nave body.
    static func chapelNave(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htChapelNaveGeo"
        let body = SCNNode(geometry: SCNBox(width: 4.5, height: 2.8, length: 3.2, chamferRadius: 0.05))
        body.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.82, blue: 0.75, alpha: 1),
            roughness: 0.9,
            map: TextureFactory3D.barnSiding
        )
        body.position.y = 1.4
        body.castsShadow = true
        root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 4.8, height: 0.12, length: 3.5, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.35, blue: 0.3, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 3.0
        roof.eulerAngles.x = -0.08
        roof.castsShadow = true
        root.addChildNode(roof)
        let door = doorFrame(material: material)
        door.position = SCNVector3(0, 0, 1.65)
        root.addChildNode(door)
        return root
    }

    /// Soft chapel steeple.
    static func chapelSteeple(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htChapelSteepleGeo"
        let base = SCNNode(geometry: SCNBox(width: 1.0, height: 1.5, length: 1.0, chamferRadius: 0.03))
        base.geometry?.firstMaterial = material
        base.position.y = 0.75
        base.castsShadow = true
        root.addChildNode(base)
        let spire = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.7, height: 2.0))
        spire.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.35, blue: 0.3, alpha: 1),
            roughness: 0.9,
            map: TextureFactory3D.shingles
        )
        spire.position.y = 2.5
        spire.castsShadow = true
        root.addChildNode(spire)
        return root
    }

    /// Soft chapel pew bench.
    static func chapelPew(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htChapelPew"
        let seat = SCNNode(geometry: SCNBox(width: 2.2, height: 0.08, length: 0.45, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material
        seat.position.y = 0.45
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 2.2, height: 0.5, length: 0.06, chamferRadius: 0.015))
        back.geometry?.firstMaterial = material
        back.position = SCNVector3(0, 0.75, -0.2)
        root.addChildNode(back)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 0.45, material: material)
            leg.position = SCNVector3(xSign * 0.9, 0.22, 0)
            root.addChildNode(leg)
        }
        return root
    }

    /// Soft stained-glass pane card.
    static func stainedGlassPane(index: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htStainedGlass-\(index)"
        let pane = SCNNode(geometry: SCNBox(width: 0.7, height: 1.2, length: 0.04, chamferRadius: 0.01))
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = TextureFactory3D.stainedGlass
        m.transparency = 0.55
        m.roughness.contents = NSNumber(value: 0.2)
        m.metalness.contents = NSNumber(value: 0.05)
        m.isDoubleSided = true
        pane.geometry?.firstMaterial = m
        pane.name = "htStainedPane"
        root.addChildNode(pane)
        return root
    }

    /// Soft windmill tower.
    static func windmillTower(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWindmillTower"
        let body = SCNNode(geometry: SCNCylinder(radius: 1.3, height: 5.5))
        (body.geometry as? SCNCylinder)?.radialSegmentCount = 16
        body.geometry?.firstMaterial = material
        body.position.y = 2.75
        body.castsShadow = true
        body.name = "htMillBody"
        root.addChildNode(body)
        let cap = SCNNode(geometry: SCNCone(topRadius: 0.15, bottomRadius: 1.5, height: 1.2))
        cap.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.38, blue: 0.3, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        cap.position.y = 6.0
        cap.castsShadow = true
        root.addChildNode(cap)
        return root
    }

    /// Soft windmill sail cross.
    static func windmillSails(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWindmillSails"
        let hub = SCNNode(geometry: SCNSphere(radius: 0.2))
        hub.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.5,
            metalness: 0.4
        )
        hub.name = "htSailHub"
        root.addChildNode(hub)
        for i in 0..<4 {
            let arm = softCapsule(radius: 0.05, height: 3.6, material: material)
            arm.eulerAngles.z = Float(i) / 4 * .pi * 2
            root.addChildNode(arm)
            let sail = ribbonCard(
                width: 0.9,
                height: 2.4,
                material: Materials3D.fabric(UIColor(red: 0.88, green: 0.85, blue: 0.75, alpha: 1))
            )
            sail.eulerAngles.z = Float(i) / 4 * .pi * 2
            sail.position = SCNVector3(
                cos(Float(i) / 4 * .pi * 2) * 1.4,
                sin(Float(i) / 4 * .pi * 2) * 1.4,
                0.1
            )
            sail.name = "htSailCanvas-\(i)"
            root.addChildNode(sail)
        }
        return root
    }

    /// Soft mill gear-house annex.
    static func millGearHouse(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillGearHouse"
        let box = SCNNode(geometry: SCNBox(width: 2.0, height: 1.8, length: 1.6, chamferRadius: 0.04))
        box.geometry?.firstMaterial = material
        box.position.y = 0.9
        box.castsShadow = true
        root.addChildNode(box)
        let roof = SCNNode(geometry: SCNBox(width: 2.2, height: 0.1, length: 1.8, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.38, blue: 0.3, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 1.9
        roof.castsShadow = true
        root.addChildNode(roof)
        return root
    }

    /// Soft millstone disc.
    static func millstone() -> SCNNode {
        let root = SCNNode()
        root.name = "htMillstoneGeo"
        let stone = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.25))
        (stone.geometry as? SCNCylinder)?.radialSegmentCount = 20
        stone.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        stone.position.y = 0.15
        stone.name = "htMillstoneDisc"
        stone.castsShadow = true
        root.addChildNode(stone)
        return root
    }

    /// Soft mill tail vane.
    static func millTailVane(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMillTailVane"
        let boom = softRailBar(length: 2.2, radius: 0.04, material: material)
        root.addChildNode(boom)
        let vane = ribbonCard(
            width: 0.8,
            height: 0.5,
            material: Materials3D.fabric(UIColor(red: 0.55, green: 0.35, blue: 0.28, alpha: 1))
        )
        vane.position = SCNVector3(1.0, 0, 0)
        vane.name = "htVaneFabric"
        root.addChildNode(vane)
        return root
    }

    /// Soft grain silo tower cylinder.
    static func grainSiloTower() -> SCNNode {
        let root = SCNNode()
        root.name = "htGrainSiloTower"
        let body = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 6.0))
        (body.geometry as? SCNCylinder)?.radialSegmentCount = 24
        body.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.72, green: 0.74, blue: 0.76, alpha: 1),
            roughness: 0.55,
            metalness: 0.4
        )
        body.position.y = 3.0
        body.name = "htSiloTowerMetal"
        body.castsShadow = true
        root.addChildNode(body)
        return root
    }

    /// Soft auger pipe.
    static func augerPipe() -> SCNNode {
        let root = SCNNode()
        root.name = "htAugerPipe"
        let pipe = softCapsule(
            radius: 0.12,
            height: 4.0,
            material: Materials3D.satin(
                UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
                roughness: 0.5,
                metalness: 0.45
            )
        )
        pipe.eulerAngles.z = 0.55
        pipe.name = "htAugerMetal"
        root.addChildNode(pipe)
        return root
    }

    /// Soft silo catwalk ring.
    static func siloCatwalkRing(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSiloCatwalkRing"
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let plank = boardwalkPlank(width: 0.7, material: material)
            plank.position = SCNVector3(cos(a) * 1.4, 0, sin(a) * 1.4)
            plank.eulerAngles.y = a
            root.addChildNode(plank)
            let post = softCapsule(radius: 0.03, height: 0.7, material: material)
            post.position = SCNVector3(cos(a) * 1.55, 0.35, sin(a) * 1.55)
            root.addChildNode(post)
        }
        return root
    }

    /// Soft silo fill-cap dome.
    static func siloFillCap() -> SCNNode {
        let root = SCNNode()
        root.name = "htSiloFillCap"
        let cap = SCNNode(geometry: SCNSphere(radius: 1.15))
        (cap.geometry as? SCNSphere)?.segmentCount = 20
        cap.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.65, green: 0.67, blue: 0.7, alpha: 1),
            roughness: 0.5,
            metalness: 0.4
        )
        cap.scale = SCNVector3(1, 0.45, 1)
        cap.name = "htSiloCapMetal"
        cap.castsShadow = true
        root.addChildNode(cap)
        return root
    }

    /// Soft silo concrete foundation.
    static func siloFoundation() -> SCNNode {
        let root = SCNNode()
        root.name = "htSiloFoundation"
        let ring = SCNNode(geometry: SCNCylinder(radius: 1.4, height: 0.25))
        (ring.geometry as? SCNCylinder)?.radialSegmentCount = 20
        ring.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.53, blue: 0.5, alpha: 1),
            roughness: 0.95
        )
        ring.position.y = 0.12
        ring.name = "htSiloConcrete"
        ring.castsShadow = true
        root.addChildNode(ring)
        return root
    }

    /// Soft octagon gazebo pavilion.
    static func gazeboPavilion(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGazeboPavilion"
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let post = softCapsule(radius: 0.07, height: 2.4, material: material)
            post.position = SCNVector3(cos(a) * 2.0, 1.2, sin(a) * 2.0)
            root.addChildNode(post)
            let rail = softRailBar(length: 1.5, radius: 0.04, material: material)
            rail.position = SCNVector3(cos(a + .pi / 8) * 1.9, 0.9, sin(a + .pi / 8) * 1.9)
            rail.eulerAngles.y = a + .pi / 8
            root.addChildNode(rail)
        }
        let roof = SCNNode(geometry: SCNCone(topRadius: 0.1, bottomRadius: 2.4, height: 1.0))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.38, blue: 0.3, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 2.9
        roof.castsShadow = true
        roof.name = "htGazeboRoof"
        root.addChildNode(roof)
        return root
    }

    /// Soft hanging flower basket.
    static func hangingBasket() -> SCNNode {
        let root = SCNNode()
        root.name = "htHangingBasket"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.22))
        pot.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.35, blue: 0.25, alpha: 1),
            roughness: 0.9
        )
        pot.castsShadow = true
        root.addChildNode(pot)
        let bush = foliagePuff(radius: 0.22, material: Materials3D.foliage(RanchPalette.meadowLit))
        bush.position.y = 0.2
        root.addChildNode(bush)
        let flower = flowerTuft(scale: 0.6)
        flower.position.y = 0.3
        root.addChildNode(flower)
        let chain = softCapsule(radius: 0.01, height: 0.35, material: Materials3D.satin(
            UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
            roughness: 0.45,
            metalness: 0.5
        ))
        chain.position.y = 0.35
        root.addChildNode(chain)
        return root
    }

    /// Soft bird feeder on post.
    static func birdFeeder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBirdFeederGeo"
        let post = softCapsule(radius: 0.04, height: 1.6, material: material)
        post.position.y = 0.8
        root.addChildNode(post)
        let house = SCNNode(geometry: SCNBox(width: 0.3, height: 0.25, length: 0.3, chamferRadius: 0.02))
        house.geometry?.firstMaterial = material
        house.position.y = 1.7
        house.castsShadow = true
        root.addChildNode(house)
        let roof = SCNNode(geometry: SCNBox(width: 0.38, height: 0.05, length: 0.38, chamferRadius: 0.01))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        roof.position.y = 1.85
        root.addChildNode(roof)
        return root
    }

    /// Soft wind spinner decorative post.
    static func windSpinner(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWindSpinnerGeo"
        let post = softCapsule(radius: 0.03, height: 1.4, material: material)
        post.position.y = 0.7
        root.addChildNode(post)
        for i in 0..<4 {
            let blade = ribbonCard(
                width: 0.35,
                height: 0.12,
                material: Materials3D.fabric(
                    [
                        UIColor(red: 0.7, green: 0.4, blue: 0.3, alpha: 1),
                        UIColor(red: 0.3, green: 0.5, blue: 0.6, alpha: 1),
                        UIColor(red: 0.85, green: 0.75, blue: 0.4, alpha: 1),
                        UIColor(red: 0.4, green: 0.6, blue: 0.4, alpha: 1),
                    ][i]
                )
            )
            blade.eulerAngles.y = Float(i) / 4 * .pi * 2
            blade.position = SCNVector3(0, 1.5, 0)
            blade.name = "htSpinnerBlade-\(i)"
            root.addChildNode(blade)
        }
        return root
    }

    /// Soft forge bellows.
    static func forgeBellows(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htForgeBellows"
        let bag = SCNNode(geometry: SCNBox(width: 0.7, height: 0.45, length: 0.5, chamferRadius: 0.08))
        bag.geometry?.firstMaterial = Materials3D.leather()
        bag.position.y = 0.55
        bag.name = "htBellowsLeather"
        bag.castsShadow = true
        root.addChildNode(bag)
        let nozzle = softCapsule(
            radius: 0.04,
            height: 0.4,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.5,
                metalness: 0.5
            )
        )
        nozzle.eulerAngles.z = .pi / 2
        nozzle.position = SCNVector3(0.5, 0.55, 0)
        nozzle.name = "htBellowsMetal"
        root.addChildNode(nozzle)
        let handle = softCapsule(radius: 0.03, height: 0.6, material: material)
        handle.position = SCNVector3(-0.2, 0.95, 0)
        handle.eulerAngles.z = 0.4
        root.addChildNode(handle)
        return root
    }

    /// Soft quench tub with water.
    static func quenchTub() -> SCNNode {
        let root = SCNNode()
        root.name = "htQuenchTubGeo"
        let tub = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.55))
        (tub.geometry as? SCNCylinder)?.radialSegmentCount = 18
        tub.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.5,
            metalness: 0.45
        )
        tub.position.y = 0.28
        tub.name = "htQuenchMetal"
        tub.castsShadow = true
        root.addChildNode(tub)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.04))
        let w = SCNMaterial()
        w.lightingModel = .physicallyBased
        w.diffuse.contents = UIColor(red: 0.35, green: 0.5, blue: 0.6, alpha: 0.7)
        w.roughness.contents = NSNumber(value: 0.2)
        w.transparency = 0.5
        water.geometry?.firstMaterial = w
        water.position.y = 0.5
        root.addChildNode(water)
        return root
    }

    /// Soft tongs / hammer rack.
    static func tongsRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTongsRackGeo"
        let post = fencePost(height: 1.4, material: material)
        root.addChildNode(post)
        for i in 0..<4 {
            let tool = softCapsule(
                radius: 0.02,
                height: 0.7,
                material: Materials3D.satin(
                    UIColor(red: 0.48, green: 0.48, blue: 0.5, alpha: 1),
                    roughness: 0.45,
                    metalness: 0.55
                )
            )
            tool.position = SCNVector3(0.15 + Float(i) * 0.08, 1.0, 0)
            tool.eulerAngles.z = 0.3
            tool.name = "htTong-\(i)"
            root.addChildNode(tool)
        }
        return root
    }

    /// Soft bar-stock rack.
    static func barStockRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBarStockRack"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 1.2, material: material)
            post.position = SCNVector3(xSign * 0.6, 0.6, 0)
            root.addChildNode(post)
        }
        for i in 0..<5 {
            let bar = softCapsule(
                radius: 0.025,
                height: 1.5,
                material: Materials3D.satin(
                    UIColor(red: 0.42, green: 0.42, blue: 0.45, alpha: 1),
                    roughness: 0.5,
                    metalness: 0.55
                )
            )
            bar.eulerAngles.z = .pi / 2
            bar.position = SCNVector3(0, 0.3 + Float(i) * 0.18, 0)
            bar.name = "htBar-\(i)"
            root.addChildNode(bar)
        }
        return root
    }

    /// Soft smithy chimney with warm glow.
    static func smithyChimney() -> SCNNode {
        let root = SCNNode()
        root.name = "htSmithyChimneyGeo"
        let stack = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 2.4))
        (stack.geometry as? SCNCylinder)?.radialSegmentCount = 14
        stack.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.35, blue: 0.32, alpha: 1),
            roughness: 0.92
        )
        stack.position.y = 1.2
        stack.name = "htChimneyStone"
        stack.castsShadow = true
        root.addChildNode(stack)
        let glow = SCNNode(geometry: SCNPlane(width: 0.5, height: 0.5))
        let g = SCNMaterial()
        g.lightingModel = .constant
        g.diffuse.contents = TextureFactory3D.forgeCoal
        g.transparency = 0.5
        g.blendMode = .add
        g.isDoubleSided = true
        glow.geometry?.firstMaterial = g
        glow.position = SCNVector3(0, 2.5, 0)
        glow.castsShadow = false
        glow.name = "htChimneyGlow"
        root.addChildNode(glow)
        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.color = UIColor(red: 1.0, green: 0.5, blue: 0.25, alpha: 1)
        light.light?.intensity = 200
        light.light?.attenuationStartDistance = 0.5
        light.light?.attenuationEndDistance = 5.0
        light.position.y = 1.5
        root.addChildNode(light)
        return root
    }

    /// Soft dog run pen — low rails.
    static func dogRunPen(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDogRunPen"
        for i in 0..<4 {
            let bay = splitRailBay(width: 1.6, material: material)
            let a = Float(i) / 4 * .pi * 2
            bay.position = SCNVector3(cos(a) * 1.2, 0, sin(a) * 1.2)
            bay.eulerAngles.y = a + .pi / 2
            root.addChildNode(bay)
        }
        return root
    }

    /// Soft dog house.
    static func dogHouse(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDogHouse"
        let body = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 1.0, chamferRadius: 0.03))
        body.geometry?.firstMaterial = material
        body.position.y = 0.35
        body.castsShadow = true
        root.addChildNode(body)
        let roof = SCNNode(geometry: SCNBox(width: 1.05, height: 0.08, length: 1.15, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.38, blue: 0.3, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 0.85
        roof.eulerAngles.x = -0.1
        roof.castsShadow = true
        root.addChildNode(roof)
        let door = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.05))
        door.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.15, green: 0.12, blue: 0.1, alpha: 1),
            roughness: 0.95
        )
        door.eulerAngles.x = .pi / 2
        door.position = SCNVector3(0, 0.3, 0.52)
        root.addChildNode(door)
        return root
    }

    /// Soft pet bowl (water or feed).
    static func petBowl(water: Bool) -> SCNNode {
        let root = SCNNode()
        root.name = water ? "htWaterBowl" : "htFeedBowl"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.08))
        (bowl.geometry as? SCNCylinder)?.radialSegmentCount = 16
        bowl.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.4,
            metalness: 0.5
        )
        bowl.position.y = 0.04
        bowl.name = "htBowlMetal"
        bowl.castsShadow = true
        root.addChildNode(bowl)
        if water {
            let liquid = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.02))
            let w = SCNMaterial()
            w.lightingModel = .physicallyBased
            w.diffuse.contents = UIColor(red: 0.4, green: 0.65, blue: 0.8, alpha: 0.7)
            w.roughness.contents = NSNumber(value: 0.15)
            w.transparency = 0.45
            liquid.geometry?.firstMaterial = w
            liquid.position.y = 0.07
            root.addChildNode(liquid)
        }
        return root
    }

    /// Soft toy basket with ball stubs.
    static func toyBasket() -> SCNNode {
        let root = SCNNode()
        root.name = "htToyBasket"
        let basket = harvestBasket()
        root.addChildNode(basket)
        for i in 0..<3 {
            let ball = SCNNode(geometry: SCNSphere(radius: 0.07))
            ball.geometry?.firstMaterial = Materials3D.fabric(
                [
                    UIColor(red: 0.75, green: 0.35, blue: 0.25, alpha: 1),
                    UIColor(red: 0.3, green: 0.5, blue: 0.65, alpha: 1),
                    UIColor(red: 0.7, green: 0.65, blue: 0.3, alpha: 1),
                ][i]
            )
            ball.position = SCNVector3(Float(i) * 0.1 - 0.1, 0.25, 0)
            ball.name = "htToyBall-\(i)"
            root.addChildNode(ball)
        }
        return root
    }

    /// Soft leash peg rail.
    static func leashPegRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htLeashPegRail"
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.15, length: 0.06, chamferRadius: 0.012))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let leash = softCapsule(radius: 0.015, height: 0.45, material: Materials3D.leather())
            leash.position = SCNVector3(Float(i) * 0.25 - 0.25, -0.2, 0.05)
            leash.name = "htLeash-\(i)"
            root.addChildNode(leash)
        }
        return root
    }

    /// Soft parked ranch wagon.
    static func ranchWagon(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRanchWagon"
        let bed = SCNNode(geometry: SCNBox(width: 2.4, height: 0.5, length: 1.3, chamferRadius: 0.03))
        bed.geometry?.firstMaterial = material
        bed.position.y = 0.85
        bed.castsShadow = true
        root.addChildNode(bed)
        let seat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.35, length: 1.2, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = material
        seat.position = SCNVector3(-0.9, 1.25, 0)
        seat.castsShadow = true
        root.addChildNode(seat)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.4, pipeRadius: 0.05))
                wheel.geometry?.firstMaterial = Materials3D.satin(
                    UIColor(red: 0.35, green: 0.3, blue: 0.25, alpha: 1),
                    roughness: 0.7,
                    metalness: 0.15
                )
                wheel.eulerAngles.y = .pi / 2
                wheel.position = SCNVector3(xSign * 0.85, 0.4, zSign * 0.75)
                wheel.name = "htWagonWheel"
                wheel.castsShadow = true
                root.addChildNode(wheel)
                let hub = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
                hub.geometry?.firstMaterial = Materials3D.satin(
                    UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                    roughness: 0.45,
                    metalness: 0.5
                )
                hub.eulerAngles.z = .pi / 2
                hub.position = SCNVector3(xSign * 0.85, 0.4, zSign * 0.75)
                hub.name = "htWagonHub"
                root.addChildNode(hub)
            }
        }
        return root
    }

    /// Soft spare wheel rack.
    static func wheelRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWheelRackGeo"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 1.6, material: material)
            post.position = SCNVector3(xSign * 0.5, 0.8, 0)
            root.addChildNode(post)
        }
        let bar = softRailBar(length: 1.2, radius: 0.04, material: material)
        bar.position.y = 1.4
        root.addChildNode(bar)
        for i in 0..<2 {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.045))
            wheel.geometry?.firstMaterial = Materials3D.wood()
            wheel.position = SCNVector3(Float(i) * 0.55 - 0.27, 0.7, 0.15)
            wheel.name = "htSpareWheel-\(i)"
            wheel.castsShadow = true
            root.addChildNode(wheel)
        }
        return root
    }

    /// Soft carriage shaft stand.
    static func shaftStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShaftStandGeo"
        let cradle = SCNNode(geometry: SCNBox(width: 0.8, height: 0.15, length: 0.4, chamferRadius: 0.02))
        cradle.geometry?.firstMaterial = material
        cradle.position.y = 0.9
        cradle.castsShadow = true
        root.addChildNode(cradle)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 0.9, material: material)
            leg.position = SCNVector3(xSign * 0.3, 0.45, 0)
            root.addChildNode(leg)
            let shaft = softCapsule(radius: 0.035, height: 2.4, material: material)
            shaft.eulerAngles.z = .pi / 2
            shaft.position = SCNVector3(0, 1.05, xSign * 0.1)
            shaft.name = "htShaft-\(xSign > 0 ? 1 : 0)"
            root.addChildNode(shaft)
        }
        return root
    }

    /// Soft harness peg rail with leather straps.
    static func harnessPegRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHarnessPegRail"
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 0.2, length: 0.08, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let strap = leatherStrap()
            strap.position = SCNVector3(Float(i) * 0.32 - 0.48, -0.2, 0.05)
            strap.name = "htHarnessLeather-\(i)"
            root.addChildNode(strap)
        }
        return root
    }

    /// Soft driving-whip rack.
    static func whipRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWhipRackGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.6, height: 0.5, length: 0.06, chamferRadius: 0.012))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let whip = softCapsule(radius: 0.012, height: 1.0, material: Materials3D.leather())
            whip.position = SCNVector3(Float(i) * 0.15 - 0.15, -0.35, 0.05)
            whip.eulerAngles.z = 0.1
            whip.name = "htWhip-\(i)"
            root.addChildNode(whip)
        }
        return root
    }

    /// Soft canvas A-frame tent.
    static func canvasTent(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCanvasTent"
        for xSign: Float in [-1, 1] {
            let pole = softCapsule(radius: 0.04, height: 2.2, material: material)
            pole.eulerAngles.z = xSign * 0.45
            pole.position = SCNVector3(xSign * 0.7, 0.9, 0)
            root.addChildNode(pole)
        }
        let canvas = ribbonCard(
            width: 2.4,
            height: 1.8,
            material: Materials3D.fabric(UIColor(red: 0.75, green: 0.7, blue: 0.55, alpha: 1))
        )
        canvas.eulerAngles.x = 0.35
        canvas.position = SCNVector3(0, 1.0, 0.2)
        canvas.name = "htTentCanvas"
        root.addChildNode(canvas)
        let ridge = softRailBar(length: 2.0, radius: 0.03, material: material)
        ridge.position.y = 1.7
        root.addChildNode(ridge)
        return root
    }

    /// Soft bedroll cylinder.
    static func bedroll() -> SCNNode {
        let root = SCNNode()
        root.name = "htBedroll"
        let roll = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 1.1))
        (roll.geometry as? SCNCylinder)?.radialSegmentCount = 14
        roll.geometry?.firstMaterial = Materials3D.fabric(
            UIColor(red: 0.35, green: 0.4, blue: 0.45, alpha: 1)
        )
        roll.eulerAngles.z = .pi / 2
        roll.castsShadow = true
        roll.name = "htBedrollFabric"
        root.addChildNode(roll)
        return root
    }

    /// Soft camp wash basin on stand.
    static func campWashBasin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCampWashBasin"
        let stand = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 0.55, chamferRadius: 0.015))
        stand.geometry?.firstMaterial = material
        stand.position.y = 0.7
        stand.castsShadow = true
        root.addChildNode(stand)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let leg = softCapsule(radius: 0.03, height: 0.7, material: material)
                leg.position = SCNVector3(xSign * 0.22, 0.35, zSign * 0.22)
                root.addChildNode(leg)
            }
        }
        let basin = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.12))
        basin.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.45,
            metalness: 0.45
        )
        basin.position.y = 0.82
        basin.name = "htBasinMetal"
        root.addChildNode(basin)
        return root
    }

    /// Soft trail map board.
    static func trailMapBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTrailMapBoard"
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.75, length: 0.06, chamferRadius: 0.015))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.trailMap
        board.geometry?.firstMaterial = mat
        board.castsShadow = true
        root.addChildNode(board)
        let post = softCapsule(radius: 0.05, height: 1.5, material: material)
        post.position.y = -0.5
        root.addChildNode(post)
        return root
    }

    /// Soft striped market awning.
    static func marketAwning(color: UIColor, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMarketAwning"
        let frame = softRailBar(length: 2.8, radius: 0.04, material: material)
        root.addChildNode(frame)
        let cloth = ribbonCard(
            width: 2.6,
            height: 1.0,
            material: Materials3D.fabric(color)
        )
        let mat = cloth.geometry?.firstMaterial
        mat?.diffuse.contents = TextureFactory3D.awningStripe(base: color)
        cloth.eulerAngles.x = 0.45
        cloth.position = SCNVector3(0, -0.35, 0.35)
        cloth.name = "htAwningFabric"
        root.addChildNode(cloth)
        return root
    }

    /// Soft hanging market sign board.
    static func hangingMarketSign(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMarketSign-\(index)"
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.45, length: 0.05, chamferRadius: 0.012))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.signBoard
        board.geometry?.firstMaterial = mat
        board.castsShadow = true
        root.addChildNode(board)
        let chain = softCapsule(radius: 0.012, height: 0.25, material: Materials3D.satin(
            UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
            roughness: 0.45,
            metalness: 0.5
        ))
        chain.position.y = 0.35
        root.addChildNode(chain)
        return root
    }

    /// Soft festival bunting string.
    static func festivalBunting() -> SCNNode {
        let root = SCNNode()
        root.name = "htFestivalBunting"
        let line = softRailBar(length: 10.0, radius: 0.012, material: Materials3D.rope())
        root.addChildNode(line)
        let colors: [UIColor] = [
            UIColor(red: 0.75, green: 0.3, blue: 0.25, alpha: 1),
            UIColor(red: 0.9, green: 0.85, blue: 0.5, alpha: 1),
            UIColor(red: 0.3, green: 0.5, blue: 0.65, alpha: 1),
            UIColor(red: 0.4, green: 0.6, blue: 0.35, alpha: 1),
            UIColor(red: 0.65, green: 0.4, blue: 0.55, alpha: 1),
        ]
        for i in 0..<12 {
            let flag = ribbonCard(
                width: 0.28,
                height: 0.35,
                material: Materials3D.fabric(colors[i % colors.count])
            )
            flag.position = SCNVector3(Float(i) * 0.8 - 4.4, -0.25, 0)
            flag.name = "htBuntingFlag-\(i)"
            root.addChildNode(flag)
        }
        return root
    }

    /// Soft barrel planter with foliage.
    static func barrelPlanter() -> SCNNode {
        let root = SCNNode()
        root.name = "htBarrelPlanter"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.7))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 16
        barrel.geometry?.firstMaterial = Materials3D.wood()
        barrel.position.y = 0.35
        barrel.castsShadow = true
        root.addChildNode(barrel)
        let bush = foliagePuff(radius: 0.35, material: Materials3D.foliage(RanchPalette.meadowLit))
        bush.position.y = 0.8
        root.addChildNode(bush)
        let flower = flowerTuft(scale: 0.8)
        flower.position.y = 0.95
        root.addChildNode(flower)
        return root
    }

    /// Soft lily pad disc with texture.
    static func lilyPadNode() -> SCNNode {
        let root = SCNNode()
        root.name = "htLilyPadNode"
        let pad = SCNNode(geometry: SCNPlane(width: 0.55, height: 0.55))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.lilyPad
        m.roughness.contents = NSNumber(value: 0.9)
        m.isDoubleSided = true
        pad.geometry?.firstMaterial = m
        pad.eulerAngles.x = -.pi / 2
        pad.castsShadow = false
        pad.name = "htLilyPad"
        root.addChildNode(pad)
        return root
    }

    /// Soft reed clump — tall thin capsules.
    static func reedClump() -> SCNNode {
        let root = SCNNode()
        root.name = "htReedClump"
        let mat = Materials3D.foliage(UIColor(red: 0.35, green: 0.5, blue: 0.32, alpha: 1))
        for i in 0..<5 {
            let reed = softCapsule(radius: 0.015, height: CGFloat(0.7 + Double(i % 3) * 0.15), material: mat)
            reed.position = SCNVector3(Float(i) * 0.06 - 0.12, 0.4, Float((i * 3) % 5) * 0.04 - 0.08)
            reed.eulerAngles.z = Float(i - 2) * 0.05
            reed.name = "htReed-\(i)"
            root.addChildNode(reed)
        }
        return root
    }

    /// Soft fishing dock.
    static func fishingDock(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFishingDock"
        for i in 0..<4 {
            let plank = boardwalkPlank(width: 0.85, material: material)
            plank.position = SCNVector3(Float(i) * 0.9, 0.12, 0)
            root.addChildNode(plank)
        }
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 0.5, material: material)
            post.position = SCNVector3(xSign * 0.3 + 3.2, 0.15, 0.6)
            root.addChildNode(post)
        }
        let rail = softRailBar(length: 1.0, radius: 0.03, material: material)
        rail.position = SCNVector3(3.2, 0.55, 0.6)
        root.addChildNode(rail)
        return root
    }

    /// Soft dragonfly perch post with tiny wing card.
    static func dragonflyPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDragonflyPost"
        let post = softCapsule(radius: 0.025, height: 0.9, material: material)
        post.position.y = 0.45
        root.addChildNode(post)
        let wing = ribbonCard(
            width: 0.18,
            height: 0.08,
            material: Materials3D.fabric(UIColor(red: 0.55, green: 0.75, blue: 0.7, alpha: 0.7))
        )
        wing.position = SCNVector3(0.08, 0.85, 0)
        wing.name = "htDragonflyWing"
        root.addChildNode(wing)
        return root
    }

    /// Soft greenhouse glass bay frame.
    static func greenhouseBay(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGreenhouseBay"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.06, height: 2.4, material: material)
            post.position = SCNVector3(xSign * 1.6, 1.2, -1.0)
            root.addChildNode(post)
            let postF = softCapsule(radius: 0.06, height: 2.4, material: material)
            postF.position = SCNVector3(xSign * 1.6, 1.2, 1.0)
            root.addChildNode(postF)
        }
        let roof = SCNNode(geometry: SCNBox(width: 3.4, height: 0.08, length: 2.2, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = material
        roof.position.y = 2.5
        roof.eulerAngles.x = -0.1
        roof.castsShadow = true
        root.addChildNode(roof)
        for i in 0..<3 {
            let pane = SCNNode(geometry: SCNBox(width: 1.0, height: 1.6, length: 0.04, chamferRadius: 0.01))
            let glass = SCNMaterial()
            glass.lightingModel = .physicallyBased
            glass.diffuse.contents = TextureFactory3D.greenhouseGlass
            glass.transparency = 0.5
            glass.roughness.contents = NSNumber(value: 0.12)
            glass.metalness.contents = NSNumber(value: 0.05)
            glass.isDoubleSided = true
            pane.geometry?.firstMaterial = glass
            pane.position = SCNVector3(Float(i) * 1.05 - 1.05, 1.2, 1.05)
            pane.name = "htGlassPane-\(i)"
            root.addChildNode(pane)
        }
        return root
    }

    /// Soft potting bench.
    static func pottingBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPottingBench"
        let top = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material
        top.position.y = 0.9
        top.castsShadow = true
        root.addChildNode(top)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let leg = softCapsule(radius: 0.04, height: 0.9, material: material)
                leg.position = SCNVector3(xSign * 0.75, 0.45, zSign * 0.28)
                root.addChildNode(leg)
            }
        }
        return root
    }

    /// Soft seedling tray with green sprouts.
    static func seedlingTray() -> SCNNode {
        let root = SCNNode()
        root.name = "htSeedlingTray"
        let tray = SCNNode(geometry: SCNBox(width: 0.55, height: 0.06, length: 0.35, chamferRadius: 0.01))
        tray.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.45, blue: 0.42, alpha: 1),
            roughness: 0.9
        )
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<6 {
            let sprout = foliagePuff(
                radius: 0.06,
                material: Materials3D.foliage(RanchPalette.meadowLit)
            )
            sprout.position = SCNVector3(Float(i % 3) * 0.15 - 0.15, 0.08, Float(i / 3) * 0.12 - 0.06)
            sprout.name = "htSeedling-\(i)"
            root.addChildNode(sprout)
        }
        return root
    }

    /// Soft mister post with haze card.
    static func misterPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMisterPost"
        let post = softCapsule(radius: 0.04, height: 2.0, material: material)
        post.position.y = 1.0
        root.addChildNode(post)
        let haze = SCNNode(geometry: SCNPlane(width: 0.8, height: 0.6))
        let h = SCNMaterial()
        h.lightingModel = .constant
        h.diffuse.contents = TextureFactory3D.hazeRibbon
        h.transparency = 0.4
        h.blendMode = .add
        h.isDoubleSided = true
        haze.geometry?.firstMaterial = h
        haze.position = SCNVector3(0.3, 1.7, 0)
        haze.castsShadow = false
        haze.name = "htMisterHaze"
        root.addChildNode(haze)
        return root
    }

    /// Soft hose bib fixture.
    static func hoseBib() -> SCNNode {
        let root = SCNNode()
        root.name = "htHoseBibGeo"
        let mount = SCNNode(geometry: SCNBox(width: 0.12, height: 0.12, length: 0.08, chamferRadius: 0.01))
        mount.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
            roughness: 0.45,
            metalness: 0.55
        )
        mount.name = "htBibMetal"
        root.addChildNode(mount)
        let spout = softCapsule(
            radius: 0.02,
            height: 0.18,
            material: Materials3D.satin(
                UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                roughness: 0.45,
                metalness: 0.55
            )
        )
        spout.eulerAngles.z = .pi / 2
        spout.position = SCNVector3(0.12, -0.02, 0)
        root.addChildNode(spout)
        return root
    }

    /// Soft shade-cloth panel.
    static func shadeCloth() -> SCNNode {
        let root = SCNNode()
        root.name = "htShadeClothGeo"
        let cloth = ribbonCard(
            width: 3.2,
            height: 1.4,
            material: Materials3D.fabric(UIColor(red: 0.55, green: 0.6, blue: 0.45, alpha: 1))
        )
        cloth.eulerAngles.x = 0.15
        cloth.name = "htShadeFabric"
        root.addChildNode(cloth)
        return root
    }

    /// Soft garden tool peg rail.
    static func gardenToolPegs(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGardenToolPegs"
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.2, length: 0.06, chamferRadius: 0.012))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let tool = softCapsule(radius: 0.02, height: 0.55, material: material)
            tool.position = SCNVector3(Float(i) * 0.28 - 0.28, -0.25, 0.05)
            tool.eulerAngles.z = 0.15
            root.addChildNode(tool)
        }
        let fork = pitchfork()
        fork.position = SCNVector3(0.35, -0.4, 0.05)
        fork.eulerAngles.z = 0.2
        root.addChildNode(fork)
        return root
    }

    /// Soft rain barrel / water butt.
    static func waterButt() -> SCNNode {
        let root = SCNNode()
        root.name = "htWaterButtGeo"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.9))
        (barrel.geometry as? SCNCylinder)?.radialSegmentCount = 18
        barrel.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.4, green: 0.45, blue: 0.42, alpha: 1),
            roughness: 0.85
        )
        barrel.position.y = 0.45
        barrel.castsShadow = true
        barrel.name = "htButtBody"
        root.addChildNode(barrel)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.36, height: 0.05))
        lid.geometry?.firstMaterial = Materials3D.wood()
        lid.position.y = 0.92
        root.addChildNode(lid)
        return root
    }

    /// Soft arched footbridge deck.
    static func footbridgeDeck(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFootbridgeDeck"
        for i in 0..<7 {
            let plank = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 1.6, chamferRadius: 0.015))
            plank.geometry?.firstMaterial = material
            let t = Float(i) / 6
            let arch: Float = sin(t * .pi) * 0.35
            plank.position = SCNVector3(Float(i) * 0.58 - 1.74, arch, 0)
            plank.castsShadow = true
            plank.name = "htBridgePlank-\(i)"
            root.addChildNode(plank)
        }
        return root
    }

    /// Soft bridge handrails on both sides.
    static func bridgeHandrails(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBridgeHandrails"
        for zSign: Float in [-1, 1] {
            for i in 0..<6 {
                let post = softCapsule(radius: 0.035, height: 0.85, material: material)
                let t = Float(i) / 5
                let arch: Float = sin(t * .pi) * 0.35
                post.position = SCNVector3(Float(i) * 0.7 - 1.75, arch + 0.5, zSign * 0.75)
                root.addChildNode(post)
            }
            let rail = softRailBar(length: 3.8, radius: 0.035, material: material)
            rail.position = SCNVector3(0, 1.05, zSign * 0.75)
            root.addChildNode(rail)
        }
        return root
    }

    /// Soft stone bridge abutment.
    static func bridgeAbutment() -> SCNNode {
        let root = SCNNode()
        root.name = "htBridgeAbutment"
        let block = SCNNode(geometry: SCNBox(width: 0.9, height: 0.7, length: 1.8, chamferRadius: 0.04))
        block.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        block.position.y = 0.35
        block.name = "htAbutStone"
        block.castsShadow = true
        root.addChildNode(block)
        return root
    }

    /// Soft XC stacked log pile jump.
    static func xcLogPile(count: Int = 2, material: SCNMaterial = Materials3D.bark()) -> SCNNode {
        let root = SCNNode()
        root.name = "htXCLogPile"
        for i in 0..<max(1, count) {
            let log = mossyLog(length: 2.4, material: material)
            log.position.y = Float(i) * 0.35
            log.eulerAngles.y = Float(i) * 0.08
            log.name = "htXCLog-\(i)"
            root.addChildNode(log)
        }
        return root
    }

    /// Soft XC brush / hedge fence.
    static func xcBrushFence(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htXCBrushFence"
        let rail = softRailBar(length: 2.8, radius: 0.06, material: material)
        rail.position.y = 0.7
        root.addChildNode(rail)
        for xSign: Float in [-1, 1] {
            let post = fencePost(height: 1.1, material: material)
            post.position = SCNVector3(xSign * 1.3, 0, 0)
            root.addChildNode(post)
        }
        for i in 0..<5 {
            let brush = foliagePuff(
                radius: 0.28 + Float(i % 2) * 0.06,
                material: Materials3D.foliage(RanchPalette.meadowLit)
            )
            brush.position = SCNVector3(Float(i) * 0.5 - 1.0, 0.55, 0.1)
            brush.name = "htXCBrushPuff-\(i)"
            root.addChildNode(brush)
        }
        return root
    }

    /// Soft XC water complex — rim + shallow pool.
    static func xcWaterComplex() -> SCNNode {
        let root = SCNNode()
        root.name = "htXCWaterComplex"
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 2.2, pipeRadius: 0.18))
        rim.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.48, blue: 0.38, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.wetSand
        )
        rim.position.y = 0.08
        rim.castsShadow = false
        rim.name = "htXCWaterRim"
        root.addChildNode(rim)
        let pool = SCNNode(geometry: SCNCylinder(radius: 2.0, height: 0.06))
        (pool.geometry as? SCNCylinder)?.radialSegmentCount = 28
        let water = SCNMaterial()
        water.lightingModel = .physicallyBased
        water.diffuse.contents = UIColor(red: 0.4, green: 0.65, blue: 0.8, alpha: 0.65)
        water.roughness.contents = NSNumber(value: 0.2)
        water.metalness.contents = NSNumber(value: 0.05)
        water.transparency = 0.5
        pool.geometry?.firstMaterial = water
        pool.position.y = 0.04
        pool.name = "htXCPool"
        root.addChildNode(pool)
        let bank = jumpStandard()
        bank.position = SCNVector3(-2.4, 0, 0)
        root.addChildNode(bank)
        return root
    }

    /// Soft XC start box.
    static func xcStartBox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htXCStartBox"
        for zSign: Float in [-1, 1] {
            let rail = softRailBar(length: 2.5, radius: 0.05, material: material)
            rail.position = SCNVector3(0, 0.9, zSign * 1.0)
            root.addChildNode(rail)
        }
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let post = fencePost(height: 1.3, material: material)
                post.position = SCNVector3(xSign * 1.15, 0, zSign * 1.0)
                root.addChildNode(post)
            }
        }
        let gate = ranchGate(width: 2.2, material: material)
        gate.position = SCNVector3(0, 0, 1.0)
        root.addChildNode(gate)
        return root
    }

    /// Soft XC course flag (red or white).
    static func xcCourseFlag(red: Bool, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = red ? "htXCFlagRed" : "htXCFlagWhite"
        let post = softCapsule(radius: 0.03, height: 1.6, material: material)
        post.position.y = 0.8
        root.addChildNode(post)
        let color = red
            ? UIColor(red: 0.75, green: 0.25, blue: 0.22, alpha: 1)
            : UIColor(red: 0.9, green: 0.9, blue: 0.88, alpha: 1)
        let flag = ribbonCard(width: 0.35, height: 0.28, material: Materials3D.fabric(color))
        flag.position = SCNVector3(0.2, 1.4, 0)
        flag.name = "htXCFlagFabric"
        root.addChildNode(flag)
        return root
    }

    /// Soft curry / dandy brush rack.
    static func curryBrushRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCurryBrushRack"
        let board = SCNNode(geometry: SCNBox(width: 0.9, height: 0.5, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        let colors: [UIColor] = [
            UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1),
            UIColor(red: 0.35, green: 0.4, blue: 0.5, alpha: 1),
            UIColor(red: 0.7, green: 0.6, blue: 0.4, alpha: 1),
            UIColor(red: 0.4, green: 0.5, blue: 0.35, alpha: 1),
        ]
        for i in 0..<4 {
            let brush = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.08))
            brush.geometry?.firstMaterial = Materials3D.fabric(colors[i])
            brush.eulerAngles.x = .pi / 2
            brush.position = SCNVector3(Float(i) * 0.2 - 0.3, 0.05, 0.08)
            brush.name = "htCurry-\(i)"
            root.addChildNode(brush)
            let handle = softCapsule(radius: 0.02, height: 0.18, material: material)
            handle.position = SCNVector3(Float(i) * 0.2 - 0.3, -0.12, 0.08)
            root.addChildNode(handle)
        }
        return root
    }

    /// Soft mane/tail comb board.
    static func maneCombBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htManeCombBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.05, chamferRadius: 0.012))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<3 {
            let comb = SCNNode(geometry: SCNBox(width: 0.08, height: 0.22, length: 0.02, chamferRadius: 0.005))
            comb.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                roughness: 0.45,
                metalness: 0.45
            )
            comb.position = SCNVector3(Float(i) * 0.18 - 0.18, -0.05, 0.04)
            comb.name = "htComb-\(i)"
            root.addChildNode(comb)
        }
        return root
    }

    /// Soft coat-polish bottle shelf.
    static func polishShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPolishShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 0.85, height: 0.07, length: 0.25, chamferRadius: 0.012))
        shelf.geometry?.firstMaterial = material
        shelf.castsShadow = true
        root.addChildNode(shelf)
        let colors: [UIColor] = [
            UIColor(red: 0.2, green: 0.25, blue: 0.4, alpha: 1),
            UIColor(red: 0.55, green: 0.35, blue: 0.2, alpha: 1),
            UIColor(red: 0.7, green: 0.7, blue: 0.65, alpha: 1),
            UIColor(red: 0.3, green: 0.45, blue: 0.35, alpha: 1),
        ]
        for i in 0..<4 {
            let bottle = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.2))
            bottle.geometry?.firstMaterial = Materials3D.satin(colors[i], roughness: 0.35, metalness: 0.15)
            bottle.position = SCNVector3(Float(i) * 0.18 - 0.27, 0.14, 0)
            bottle.name = "htPolishBottle-\(i)"
            bottle.castsShadow = true
            root.addChildNode(bottle)
        }
        return root
    }

    /// Soft show-towel rail.
    static func showTowelRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShowTowelRail"
        let rail = softRailBar(length: 1.2, radius: 0.03, material: material)
        root.addChildNode(rail)
        let colors: [UIColor] = [
            UIColor(red: 0.9, green: 0.88, blue: 0.82, alpha: 1),
            UIColor(red: 0.55, green: 0.65, blue: 0.7, alpha: 1),
            UIColor(red: 0.7, green: 0.5, blue: 0.4, alpha: 1),
        ]
        for i in 0..<3 {
            let towel = ribbonCard(width: 0.35, height: 0.5, material: Materials3D.fabric(colors[i]))
            towel.position = SCNVector3(Float(i) * 0.35 - 0.35, -0.25, 0.02)
            towel.name = "htShowTowel-\(i)"
            root.addChildNode(towel)
        }
        return root
    }

    /// Soft three-step mounting block.
    static func mountingBlock(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMountingBlockGeo"
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(
                width: CGFloat(0.9 - Double(i) * 0.15),
                height: 0.22,
                length: CGFloat(0.55 - Double(i) * 0.08),
                chamferRadius: 0.02
            ))
            step.geometry?.firstMaterial = material
            step.position = SCNVector3(0, Float(i) * 0.22 + 0.11, Float(i) * 0.08)
            step.castsShadow = true
            step.name = "htMountStep-\(i)"
            root.addChildNode(step)
        }
        return root
    }

    /// Soft hoof-pick caddy.
    static func hoofPickCaddy(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHoofPickCaddyGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.22, chamferRadius: 0.015))
        tray.geometry?.firstMaterial = material
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<3 {
            let pick = softCapsule(
                radius: 0.01,
                height: 0.2,
                material: Materials3D.satin(
                    UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                    roughness: 0.4,
                    metalness: 0.55
                )
            )
            pick.position = SCNVector3(Float(i) * 0.08 - 0.08, 0.12, 0)
            pick.name = "htHoofPick-\(i)"
            root.addChildNode(pick)
        }
        return root
    }

    /// Soft spray-bottle tray.
    static func sprayBottleTray(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSprayTrayGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.06, length: 0.28, chamferRadius: 0.012))
        tray.geometry?.firstMaterial = material
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<3 {
            let bottle = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 0.22))
            bottle.geometry?.firstMaterial = Materials3D.satin(
                [
                    UIColor(red: 0.3, green: 0.55, blue: 0.65, alpha: 1),
                    UIColor(red: 0.65, green: 0.7, blue: 0.4, alpha: 1),
                    UIColor(red: 0.7, green: 0.55, blue: 0.35, alpha: 1),
                ][i],
                roughness: 0.4,
                metalness: 0.1
            )
            bottle.position = SCNVector3(Float(i) * 0.14 - 0.14, 0.14, 0)
            bottle.name = "htSprayBottle-\(i)"
            bottle.castsShadow = true
            root.addChildNode(bottle)
        }
        return root
    }

    /// Soft covered grain bin.
    static func grainBin(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGrainBin-\(index)"
        let body = SCNNode(geometry: SCNBox(width: 0.85, height: 1.0, length: 0.7, chamferRadius: 0.03))
        body.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.6,
            metalness: 0.35
        )
        body.position.y = 0.5
        body.name = "htBinMetal"
        body.castsShadow = true
        root.addChildNode(body)
        let lid = SCNNode(geometry: SCNBox(width: 0.9, height: 0.06, length: 0.75, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material
        lid.position = SCNVector3(0, 1.05, -0.05)
        lid.eulerAngles.x = -0.2
        lid.castsShadow = true
        root.addChildNode(lid)
        let label = ribbonCard(
            width: 0.35,
            height: 0.18,
            material: Materials3D.fabric(
                [
                    UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1),
                    UIColor(red: 0.45, green: 0.55, blue: 0.35, alpha: 1),
                    UIColor(red: 0.55, green: 0.4, blue: 0.3, alpha: 1),
                    UIColor(red: 0.4, green: 0.45, blue: 0.55, alpha: 1),
                ][index % 4]
            )
        )
        label.position = SCNVector3(0, 0.55, 0.36)
        root.addChildNode(label)
        return root
    }

    /// Soft scoop rack with hanging scoops.
    static func scoopRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htScoopRackGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.15, length: 0.08, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let scoop = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.2))
            scoop.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
                roughness: 0.45,
                metalness: 0.5
            )
            scoop.position = SCNVector3(Float(i) * 0.22 - 0.33, -0.25, 0.05)
            scoop.name = "htScoop-\(i)"
            root.addChildNode(scoop)
            let handle = softCapsule(radius: 0.015, height: 0.25, material: material)
            handle.position = SCNVector3(Float(i) * 0.22 - 0.33, -0.05, 0.05)
            root.addChildNode(handle)
        }
        return root
    }

    /// Soft feed scale platform.
    static func feedScale() -> SCNNode {
        let root = SCNNode()
        root.name = "htFeedScaleGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.55, chamferRadius: 0.02))
        base.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
            roughness: 0.5,
            metalness: 0.55
        )
        base.position.y = 0.04
        base.name = "htScaleMetal"
        base.castsShadow = true
        root.addChildNode(base)
        let dial = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.04))
        dial.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.82, blue: 0.75, alpha: 1),
            roughness: 0.7
        )
        dial.eulerAngles.x = .pi / 2
        dial.position = SCNVector3(0, 0.25, -0.2)
        root.addChildNode(dial)
        let stem = softCapsule(
            radius: 0.025,
            height: 0.25,
            material: Materials3D.satin(
                UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
                roughness: 0.5,
                metalness: 0.5
            )
        )
        stem.position = SCNVector3(0, 0.18, -0.2)
        root.addChildNode(stem)
        return root
    }

    /// Soft ration chalkboard.
    static func rationChalkboard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRationBoardGeo"
        let frame = SCNNode(geometry: SCNBox(width: 1.1, height: 0.8, length: 0.06, chamferRadius: 0.015))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.rationChalk
        frame.geometry?.firstMaterial = mat
        frame.castsShadow = true
        root.addChildNode(frame)
        return root
    }

    /// Soft supplement bottle shelf.
    static func supplementShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSupplementShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.28, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material
        shelf.castsShadow = true
        root.addChildNode(shelf)
        let colors: [UIColor] = [
            UIColor(red: 0.55, green: 0.25, blue: 0.2, alpha: 1),
            UIColor(red: 0.25, green: 0.4, blue: 0.55, alpha: 1),
            UIColor(red: 0.7, green: 0.6, blue: 0.3, alpha: 1),
            UIColor(red: 0.3, green: 0.5, blue: 0.35, alpha: 1),
            UIColor(red: 0.45, green: 0.35, blue: 0.5, alpha: 1),
        ]
        for i in 0..<5 {
            let bottle = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.22))
            bottle.geometry?.firstMaterial = Materials3D.satin(colors[i], roughness: 0.4, metalness: 0.1)
            bottle.position = SCNVector3(Float(i) * 0.18 - 0.36, 0.15, 0)
            bottle.name = "htSuppBottle-\(i)"
            bottle.castsShadow = true
            root.addChildNode(bottle)
        }
        return root
    }

    /// Soft aisle feed cart.
    static func feedCart(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFeedCartGeo"
        let tub = SCNNode(geometry: SCNBox(width: 0.9, height: 0.45, length: 0.55, chamferRadius: 0.03))
        tub.geometry?.firstMaterial = material
        tub.position.y = 0.55
        tub.castsShadow = true
        root.addChildNode(tub)
        for xSign: Float in [-1, 1] {
            let wheel = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.06))
            wheel.geometry?.firstMaterial = Materials3D.matte(
                UIColor(red: 0.25, green: 0.25, blue: 0.25, alpha: 1),
                roughness: 0.85
            )
            wheel.eulerAngles.z = .pi / 2
            wheel.position = SCNVector3(xSign * 0.4, 0.14, 0)
            wheel.name = "htCartWheel"
            root.addChildNode(wheel)
        }
        let handle = softRailBar(length: 0.7, radius: 0.025, material: material)
        handle.position = SCNVector3(0, 0.95, -0.4)
        handle.eulerAngles.x = 0.4
        root.addChildNode(handle)
        return root
    }

    /// Soft mouse-guard metal strip.
    static func mouseGuardStrip() -> SCNNode {
        let root = SCNNode()
        root.name = "htMouseGuardGeo"
        let strip = SCNNode(geometry: SCNBox(width: 4.2, height: 0.12, length: 0.04, chamferRadius: 0.005))
        strip.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.45,
            metalness: 0.6
        )
        strip.name = "htGuardMetal"
        strip.castsShadow = true
        root.addChildNode(strip)
        return root
    }

    /// Soft croquet wicket arch.
    static func croquetWicket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCroquetWicket"
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.02, height: 0.45, material: material)
            leg.position = SCNVector3(xSign * 0.12, 0.22, 0)
            root.addChildNode(leg)
        }
        let top = softRailBar(length: 0.28, radius: 0.02, material: material)
        top.position.y = 0.45
        root.addChildNode(top)
        return root
    }

    /// Soft croquet mallet stand.
    static func malletStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMalletStand"
        let rack = softRailBar(length: 0.8, radius: 0.03, material: material)
        rack.position.y = 0.7
        root.addChildNode(rack)
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.035, height: 0.75, material: material)
            post.position = SCNVector3(xSign * 0.35, 0.38, 0)
            root.addChildNode(post)
        }
        for i in 0..<3 {
            let handle = softCapsule(radius: 0.018, height: 0.7, material: material)
            handle.position = SCNVector3(Float(i) * 0.2 - 0.2, 0.55, 0.05)
            handle.eulerAngles.z = 0.2
            root.addChildNode(handle)
            let head = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.14))
            head.geometry?.firstMaterial = Materials3D.wood()
            head.eulerAngles.z = .pi / 2
            head.position = SCNVector3(Float(i) * 0.2 - 0.2, 0.22, 0.05)
            head.name = "htMalletHead-\(i)"
            root.addChildNode(head)
        }
        return root
    }

    /// Soft stone bird bath.
    static func birdBath() -> SCNNode {
        let root = SCNNode()
        root.name = "htBirdBathGeo"
        let pedestal = softCapsule(
            radius: 0.1,
            height: 0.7,
            material: Materials3D.matte(
                UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1),
                roughness: 0.95
            )
        )
        pedestal.position.y = 0.35
        pedestal.name = "htBathStone"
        root.addChildNode(pedestal)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.1))
        (bowl.geometry as? SCNCylinder)?.radialSegmentCount = 20
        bowl.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.58, green: 0.55, blue: 0.5, alpha: 1),
            roughness: 0.92
        )
        bowl.position.y = 0.75
        bowl.castsShadow = true
        root.addChildNode(bowl)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.03))
        let w = SCNMaterial()
        w.lightingModel = .physicallyBased
        w.diffuse.contents = UIColor(red: 0.45, green: 0.7, blue: 0.85, alpha: 0.7)
        w.roughness.contents = NSNumber(value: 0.15)
        w.metalness.contents = NSNumber(value: 0.05)
        w.transparency = 0.45
        water.geometry?.firstMaterial = w
        water.position.y = 0.8
        water.name = "htBathWater"
        root.addChildNode(water)
        return root
    }

    /// Soft hedge section puff row.
    static func hedgeSection() -> SCNNode {
        let root = SCNNode()
        root.name = "htHedgeSection"
        for i in 0..<3 {
            let puff = foliagePuff(
                radius: 0.35 + Float(i % 2) * 0.08,
                material: Materials3D.foliage(RanchPalette.meadowLit)
            )
            puff.position = SCNVector3(Float(i) * 0.4 - 0.4, 0.35, 0)
            root.addChildNode(puff)
        }
        return root
    }

    /// Soft clothesline with hanging fabric cards.
    static func clothesline(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htClotheslineGeo"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 2.0, material: material)
            post.position = SCNVector3(xSign * 1.8, 1.0, 0)
            root.addChildNode(post)
        }
        let line = softRailBar(length: 3.7, radius: 0.015, material: Materials3D.rope())
        line.position.y = 1.85
        root.addChildNode(line)
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.85, blue: 0.82, alpha: 1),
            UIColor(red: 0.55, green: 0.65, blue: 0.75, alpha: 1),
            UIColor(red: 0.7, green: 0.45, blue: 0.4, alpha: 1),
            UIColor(red: 0.9, green: 0.88, blue: 0.75, alpha: 1),
        ]
        for i in 0..<4 {
            let cloth = ribbonCard(
                width: 0.45,
                height: 0.55,
                material: Materials3D.fabric(colors[i])
            )
            cloth.position = SCNVector3(Float(i) * 0.85 - 1.3, 1.45, 0.02)
            cloth.name = "htCloth-\(i)"
            root.addChildNode(cloth)
        }
        return root
    }

    /// Soft multi-tier hay stack.
    static func hayStack(tiers: Int = 2, material: SCNMaterial = Materials3D.hay()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHayStack"
        for t in 0..<max(1, tiers) {
            let bale = hayBale(material: material)
            bale.position.y = Float(t) * 0.55
            bale.eulerAngles.y = Float(t) * 0.15
            bale.name = "htHayStackTier-\(t)"
            root.addChildNode(bale)
        }
        return root
    }

    /// Soft loft access ladder.
    static func loftLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htLoftLadderGeo"
        for xSign: Float in [-1, 1] {
            let rail = softCapsule(radius: 0.04, height: 3.2, material: material)
            rail.position = SCNVector3(xSign * 0.28, 1.6, 0)
            root.addChildNode(rail)
        }
        for i in 0..<8 {
            let rung = softRailBar(length: 0.6, radius: 0.025, material: material)
            rung.position.y = 0.35 + Float(i) * 0.35
            root.addChildNode(rung)
        }
        return root
    }

    /// Soft rope pulley block.
    static func ropePulley() -> SCNNode {
        let root = SCNNode()
        root.name = "htRopePulley"
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.14, pipeRadius: 0.035))
        wheel.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.5,
            metalness: 0.55
        )
        wheel.eulerAngles.x = .pi / 2
        wheel.name = "htPulleyMetal"
        wheel.castsShadow = true
        root.addChildNode(wheel)
        let rope = softCapsule(radius: 0.02, height: 2.4, material: Materials3D.rope())
        rope.position.y = -1.2
        root.addChildNode(rope)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.015))
        hook.geometry?.firstMaterial = wheel.geometry?.firstMaterial
        hook.position.y = -2.4
        hook.name = "htPulleyHook"
        root.addChildNode(hook)
        return root
    }

    /// Soft loft door panel with barn-loft map.
    static func loftDoorPanel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htLoftDoorPanel"
        let door = SCNNode(geometry: SCNBox(width: 1.3, height: 1.1, length: 0.08, chamferRadius: 0.02))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.barnLoftDoor
        door.geometry?.firstMaterial = mat
        door.castsShadow = true
        root.addChildNode(door)
        return root
    }

    /// Soft grain chute — angled metal trough.
    static func grainChute() -> SCNNode {
        let root = SCNNode()
        root.name = "htGrainChuteGeo"
        let trough = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 2.2, chamferRadius: 0.02))
        trough.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.55,
            metalness: 0.4
        )
        trough.eulerAngles.x = 0.55
        trough.position.y = 0.4
        trough.name = "htChuteMetal"
        trough.castsShadow = true
        root.addChildNode(trough)
        let hopper = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.45, chamferRadius: 0.02))
        hopper.geometry?.firstMaterial = Materials3D.wood()
        hopper.position = SCNVector3(0, 1.1, -0.9)
        hopper.castsShadow = true
        root.addChildNode(hopper)
        return root
    }

    /// Soft pitchfork rack with two forks.
    static func pitchforkRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPitchforkRack"
        let rail = softRailBar(length: 1.2, radius: 0.04, material: material)
        rail.position.y = 1.2
        root.addChildNode(rail)
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: 1.4, material: material)
            post.position = SCNVector3(xSign * 0.55, 0.7, 0)
            root.addChildNode(post)
        }
        for i in 0..<2 {
            let fork = pitchfork()
            fork.position = SCNVector3(Float(i) * 0.45 - 0.22, 0.3, 0.08)
            fork.eulerAngles.z = 0.1
            root.addChildNode(fork)
        }
        return root
    }

    /// Soft bale-lift guide rail.
    static func baleLiftRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBaleLiftRailGeo"
        let beam = softRailBar(length: 4.0, radius: 0.06, material: material)
        root.addChildNode(beam)
        for i in 0..<3 {
            let hanger = softCapsule(radius: 0.02, height: 0.35, material: Materials3D.rope())
            hanger.position = SCNVector3(Float(i) * 1.2 - 1.2, -0.2, 0)
            root.addChildNode(hanger)
        }
        return root
    }

    /// Soft porch rocking chair.
    static func rockingChair(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRocker"
        let seat = SCNNode(geometry: SCNBox(width: 0.55, height: 0.06, length: 0.5, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material
        seat.position.y = 0.42
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 0.55, height: 0.55, length: 0.05, chamferRadius: 0.015))
        back.geometry?.firstMaterial = material
        back.position = SCNVector3(0, 0.72, -0.22)
        back.eulerAngles.x = -0.15
        back.castsShadow = true
        root.addChildNode(back)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.03, height: 0.42, material: material)
            leg.position = SCNVector3(xSign * 0.2, 0.21, 0.15)
            root.addChildNode(leg)
            let rear = softCapsule(radius: 0.03, height: 0.42, material: material)
            rear.position = SCNVector3(xSign * 0.2, 0.21, -0.15)
            root.addChildNode(rear)
            let rocker = softRailBar(length: 0.7, radius: 0.025, material: material)
            rocker.position = SCNVector3(xSign * 0.22, 0.03, 0)
            rocker.eulerAngles.y = .pi / 2
            root.addChildNode(rocker)
        }
        let cushion = SCNNode(geometry: SCNBox(width: 0.48, height: 0.05, length: 0.42, chamferRadius: 0.02))
        cushion.geometry?.firstMaterial = Materials3D.fabric(
            UIColor(red: 0.55, green: 0.35, blue: 0.28, alpha: 1)
        )
        cushion.position.y = 0.48
        cushion.name = "htRockerCushion"
        root.addChildNode(cushion)
        return root
    }

    /// Soft porch planter pot with foliage.
    static func porchPlanter() -> SCNNode {
        let root = SCNNode()
        root.name = "htPorchPlanter"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.35))
        (pot.geometry as? SCNCylinder)?.radialSegmentCount = 16
        pot.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.55, green: 0.38, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        pot.position.y = 0.18
        pot.castsShadow = true
        root.addChildNode(pot)
        let bush = foliagePuff(radius: 0.28, material: Materials3D.foliage(RanchPalette.meadowLit))
        bush.position.y = 0.42
        root.addChildNode(bush)
        return root
    }

    /// Soft dinner bell on post.
    static func dinnerBell(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDinnerBellGeo"
        let post = softCapsule(radius: 0.05, height: 1.6, material: material)
        post.position.y = 0.8
        root.addChildNode(post)
        let arm = softRailBar(length: 0.4, radius: 0.03, material: material)
        arm.position = SCNVector3(0.2, 1.5, 0)
        root.addChildNode(arm)
        let bell = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.18))
        bell.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.7, green: 0.55, blue: 0.25, alpha: 1),
            roughness: 0.4,
            metalness: 0.55
        )
        bell.position = SCNVector3(0.35, 1.35, 0)
        bell.name = "htBellMetal"
        bell.castsShadow = true
        root.addChildNode(bell)
        return root
    }

    /// Soft boot tray with two boot stubs.
    static func bootTray(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBootTrayGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.7, height: 0.06, length: 0.4, chamferRadius: 0.015))
        tray.geometry?.firstMaterial = material
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.14, height: 0.28, length: 0.28, chamferRadius: 0.02))
            boot.geometry?.firstMaterial = Materials3D.leather()
            boot.position = SCNVector3(Float(i) * 0.28 - 0.14, 0.17, 0)
            boot.name = "htPorchBoot-\(i)"
            boot.castsShadow = true
            root.addChildNode(boot)
        }
        return root
    }

    /// Soft porch swing seat on twin posts.
    static func porchSwing(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPorchSwingGeo"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.06, height: 2.2, material: material)
            post.position = SCNVector3(xSign * 0.85, 1.1, 0)
            root.addChildNode(post)
        }
        let bar = softRailBar(length: 1.8, radius: 0.04, material: material)
        bar.position.y = 2.1
        root.addChildNode(bar)
        let seat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.06, length: 0.5, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material
        seat.position.y = 0.85
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 1.4, height: 0.45, length: 0.05, chamferRadius: 0.015))
        back.geometry?.firstMaterial = material
        back.position = SCNVector3(0, 1.1, -0.22)
        root.addChildNode(back)
        for xSign: Float in [-1, 1] {
            let rope = softCapsule(
                radius: 0.015,
                height: 1.2,
                material: Materials3D.rope()
            )
            rope.position = SCNVector3(xSign * 0.6, 1.5, 0)
            root.addChildNode(rope)
        }
        return root
    }

    /// Soft wind chime hanging cluster.
    static func windChime() -> SCNNode {
        let root = SCNNode()
        root.name = "htWindChimeGeo"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.04))
        disc.geometry?.firstMaterial = Materials3D.wood()
        root.addChildNode(disc)
        for i in 0..<5 {
            let tube = SCNNode(geometry: SCNCylinder(radius: 0.015, height: CGFloat(0.25 + Double(i) * 0.05)))
            tube.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.65, green: 0.55, blue: 0.3, alpha: 1),
                roughness: 0.45,
                metalness: 0.5
            )
            tube.position = SCNVector3(Float(i) * 0.04 - 0.08, -0.2 - Float(i) * 0.02, 0)
            tube.name = "htChimeTube-\(i)"
            root.addChildNode(tube)
        }
        return root
    }

    /// Soft milk can prop.
    static func milkCan() -> SCNNode {
        let root = SCNNode()
        root.name = "htMilkCanGeo"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.55))
        (body.geometry as? SCNCylinder)?.radialSegmentCount = 18
        body.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.7, green: 0.72, blue: 0.74, alpha: 1),
            roughness: 0.4,
            metalness: 0.55
        )
        body.position.y = 0.28
        body.name = "htMilkCanMetal"
        body.castsShadow = true
        root.addChildNode(body)
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.08))
        lid.geometry?.firstMaterial = body.geometry?.firstMaterial
        lid.position.y = 0.6
        root.addChildNode(lid)
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = body.geometry?.firstMaterial
        handle.eulerAngles.x = .pi / 2
        handle.position = SCNVector3(0, 0.55, 0)
        root.addChildNode(handle)
        return root
    }

    /// Soft salt lick block on stand.
    static func saltLick() -> SCNNode {
        let root = SCNNode()
        root.name = "htSaltLickGeo"
        let stand = SCNNode(geometry: SCNBox(width: 0.4, height: 0.12, length: 0.4, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = Materials3D.wood()
        stand.position.y = 0.06
        stand.castsShadow = true
        root.addChildNode(stand)
        let block = SCNNode(geometry: SCNBox(width: 0.28, height: 0.22, length: 0.28, chamferRadius: 0.025))
        let salt = SCNMaterial()
        salt.lightingModel = .lambert
        salt.diffuse.contents = TextureFactory3D.saltBlock
        salt.roughness.contents = NSNumber(value: 0.97)
        block.geometry?.firstMaterial = salt
        block.position.y = 0.23
        block.name = "htSaltBlock"
        block.castsShadow = true
        root.addChildNode(block)
        return root
    }

    /// Soft three-sided run-in shade shelter.
    static func shadeShelter(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShadeShelterGeo"
        let roof = SCNNode(geometry: SCNBox(width: 3.6, height: 0.1, length: 2.8, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.38, blue: 0.3, alpha: 1),
            roughness: 0.92,
            map: TextureFactory3D.shingles
        )
        roof.position.y = 2.4
        roof.eulerAngles.x = -0.08
        roof.castsShadow = true
        root.addChildNode(roof)
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.08, height: 2.3, material: material)
            post.position = SCNVector3(xSign * 1.5, 1.15, -1.1)
            root.addChildNode(post)
        }
        let back = SCNNode(geometry: SCNBox(width: 3.4, height: 1.8, length: 0.08, chamferRadius: 0.015))
        back.geometry?.firstMaterial = material
        back.position = SCNVector3(0, 1.0, -1.3)
        back.castsShadow = true
        root.addChildNode(back)
        let side = SCNNode(geometry: SCNBox(width: 0.08, height: 1.6, length: 2.2, chamferRadius: 0.015))
        side.geometry?.firstMaterial = material
        side.position = SCNVector3(-1.6, 0.9, -0.2)
        side.castsShadow = true
        root.addChildNode(side)
        return root
    }

    /// Soft covered mineral feeder.
    static func mineralFeeder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMineralFeederGeo"
        let tub = SCNNode(geometry: SCNBox(width: 0.7, height: 0.35, length: 0.45, chamferRadius: 0.03))
        tub.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.88
        )
        tub.position.y = 0.55
        tub.name = "htMineralTub"
        tub.castsShadow = true
        root.addChildNode(tub)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 0.5, material: material)
            leg.position = SCNVector3(xSign * 0.28, 0.25, 0)
            root.addChildNode(leg)
        }
        let lid = SCNNode(geometry: SCNBox(width: 0.75, height: 0.05, length: 0.5, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material
        lid.position = SCNVector3(0, 0.85, -0.05)
        lid.eulerAngles.x = -0.35
        lid.castsShadow = true
        root.addChildNode(lid)
        return root
    }

    /// Soft painted grazing rotation marker.
    static func grazingMarker(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htGrazingMarker-\(index)"
        let post = fencePost(material: material)
        root.addChildNode(post)
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.55, blue: 0.2, alpha: 1),
            UIColor(red: 0.25, green: 0.45, blue: 0.55, alpha: 1),
            UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1),
            UIColor(red: 0.6, green: 0.3, blue: 0.28, alpha: 1),
        ]
        let flag = ribbonCard(
            width: 0.35,
            height: 0.28,
            material: Materials3D.fabric(colors[index % colors.count])
        )
        flag.position = SCNVector3(0.2, 1.5, 0)
        flag.name = "htGrazingFlag"
        root.addChildNode(flag)
        return root
    }

    /// Soft manure rake leaning on post.
    static func manureRake(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htManureRakeGeo"
        let post = fencePost(material: material)
        root.addChildNode(post)
        let handle = softCapsule(radius: 0.025, height: 1.4, material: material)
        handle.eulerAngles.z = 0.25
        handle.position = SCNVector3(0.15, 0.9, 0.05)
        root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.12, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
            roughness: 0.5,
            metalness: 0.45
        )
        head.position = SCNVector3(0.35, 0.25, 0.05)
        head.name = "htRakeHead"
        head.castsShadow = true
        root.addChildNode(head)
        for i in 0..<5 {
            let tine = softCapsule(
                radius: 0.008,
                height: 0.18,
                material: Materials3D.satin(
                    UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                    roughness: 0.45,
                    metalness: 0.5
                )
            )
            tine.position = SCNVector3(0.2 + Float(i) * 0.07, 0.12, 0.05)
            root.addChildNode(tine)
        }
        return root
    }

    /// Soft fly-sheet drying rail with hanging sheet card.
    static func flySheetRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFlySheetRailGeo"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.06, height: 1.8, material: material)
            post.position = SCNVector3(xSign * 1.1, 0.9, 0)
            root.addChildNode(post)
        }
        let bar = softRailBar(length: 2.3, radius: 0.04, material: material)
        bar.position.y = 1.7
        root.addChildNode(bar)
        let sheet = ribbonCard(
            width: 1.4,
            height: 1.0,
            material: Materials3D.fabric(UIColor(red: 0.55, green: 0.62, blue: 0.48, alpha: 1))
        )
        sheet.position = SCNVector3(0, 1.1, 0.05)
        sheet.name = "htFlySheetFabric"
        root.addChildNode(sheet)
        return root
    }

    /// Soft farrier anvil on stump.
    static func farrierAnvil() -> SCNNode {
        let root = SCNNode()
        root.name = "htAnvil"
        let stump = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.55))
        (stump.geometry as? SCNCylinder)?.radialSegmentCount = 16
        stump.geometry?.firstMaterial = Materials3D.bark()
        stump.position.y = 0.28
        stump.castsShadow = true
        root.addChildNode(stump)
        let body = SCNNode(geometry: SCNBox(width: 0.55, height: 0.22, length: 0.28, chamferRadius: 0.03))
        body.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.42, green: 0.42, blue: 0.45, alpha: 1),
            roughness: 0.5,
            metalness: 0.65
        )
        body.position.y = 0.66
        body.name = "htAnvilMetal"
        body.castsShadow = true
        root.addChildNode(body)
        let horn = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.08, height: 0.32))
        horn.geometry?.firstMaterial = body.geometry?.firstMaterial
        horn.eulerAngles.z = .pi / 2
        horn.position = SCNVector3(0.38, 0.66, 0)
        horn.name = "htAnvilHorn"
        root.addChildNode(horn)
        return root
    }

    /// Soft three-leg hoof stand.
    static func hoofStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHoofStandGeo"
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.06))
        pad.geometry?.firstMaterial = Materials3D.fabric(
            UIColor(red: 0.35, green: 0.28, blue: 0.22, alpha: 1)
        )
        pad.position.y = 0.72
        pad.castsShadow = true
        root.addChildNode(pad)
        for i in 0..<3 {
            let a = Float(i) / 3 * .pi * 2
            let leg = softCapsule(radius: 0.03, height: 0.72, material: material)
            leg.position = SCNVector3(cos(a) * 0.22, 0.36, sin(a) * 0.22)
            root.addChildNode(leg)
        }
        return root
    }

    /// Soft horseshoe wall rack.
    static func shoeWall(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShoeWallGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 0.7, length: 0.06, chamferRadius: 0.015))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.shoeRackBoard
        board.geometry?.firstMaterial = mat
        board.castsShadow = true
        root.addChildNode(board)
        for row in 0..<2 {
            for col in 0..<4 {
                let shoe = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.018))
                shoe.geometry?.firstMaterial = Materials3D.satin(
                    UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1),
                    roughness: 0.55,
                    metalness: 0.6
                )
                shoe.eulerAngles.x = .pi / 2
                shoe.position = SCNVector3(
                    Float(col) * 0.3 - 0.45,
                    Float(row) * 0.28 - 0.1,
                    0.06
                )
                shoe.name = "htShoe-\(row)-\(col)"
                root.addChildNode(shoe)
            }
        }
        return root
    }

    /// Soft rasp / file tool rack.
    static func raspRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRaspRackGeo"
        let post = fencePost(material: material)
        root.addChildNode(post)
        for i in 0..<4 {
            let rasp = SCNNode(geometry: SCNBox(width: 0.04, height: 0.55, length: 0.02, chamferRadius: 0.005))
            rasp.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                roughness: 0.45,
                metalness: 0.55
            )
            rasp.position = SCNVector3(0.12 + Float(i) * 0.08, 1.1, 0)
            rasp.name = "htRasp-\(i)"
            rasp.castsShadow = true
            root.addChildNode(rasp)
            let handle = softCapsule(
                radius: 0.025,
                height: 0.12,
                material: Materials3D.wood()
            )
            handle.position = SCNVector3(0.12 + Float(i) * 0.08, 0.78, 0)
            root.addChildNode(handle)
        }
        return root
    }

    /// Soft forge / coal pot with warm omni.
    static func forgePot() -> SCNNode {
        let root = SCNNode()
        root.name = "htForgePot"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.35))
        (pot.geometry as? SCNCylinder)?.radialSegmentCount = 18
        pot.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.28, green: 0.26, blue: 0.24, alpha: 1),
            roughness: 0.92
        )
        pot.position.y = 0.18
        pot.castsShadow = true
        root.addChildNode(pot)
        let coals = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.08))
        let coalMat = SCNMaterial()
        coalMat.lightingModel = .constant
        coalMat.diffuse.contents = TextureFactory3D.forgeCoal
        coalMat.emission.contents = UIColor(red: 0.9, green: 0.4, blue: 0.15, alpha: 1)
        coalMat.emission.intensity = 0.45
        coals.geometry?.firstMaterial = coalMat
        coals.position.y = 0.38
        coals.name = "htForgeCoals"
        root.addChildNode(coals)
        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.color = UIColor(red: 1.0, green: 0.55, blue: 0.25, alpha: 1)
        light.light?.intensity = 280
        light.light?.attenuationStartDistance = 0.4
        light.light?.attenuationEndDistance = 4.5
        light.position.y = 0.5
        light.name = "htForgeLight"
        root.addChildNode(light)
        return root
    }

    /// Soft leather farrier apron card.
    static func leatherApron() -> SCNNode {
        let root = SCNNode()
        root.name = "htLeatherApron"
        let card = ribbonCard(
            width: 0.55,
            height: 0.85,
            material: Materials3D.leather()
        )
        card.name = "htApronLeather"
        root.addChildNode(card)
        return root
    }

    /// Soft scrap clinch bin.
    static func scrapBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htScrapBinGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.4, length: 0.4, chamferRadius: 0.02))
        box.geometry?.firstMaterial = material
        box.position.y = 0.2
        box.castsShadow = true
        root.addChildNode(box)
        for i in 0..<3 {
            let scrap = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
            scrap.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.38, green: 0.38, blue: 0.4, alpha: 1),
                roughness: 0.6,
                metalness: 0.5
            )
            scrap.position = SCNVector3(Float(i) * 0.1 - 0.1, 0.42, 0)
            scrap.eulerAngles.x = .pi / 2
            scrap.name = "htScrap-\(i)"
            root.addChildNode(scrap)
        }
        return root
    }

    /// Soft nail / clinch caddy tray.
    static func nailCaddy(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htNailCaddyGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.22, chamferRadius: 0.015))
        tray.geometry?.firstMaterial = material
        tray.castsShadow = true
        root.addChildNode(tray)
        for i in 0..<6 {
            let nail = softCapsule(
                radius: 0.008,
                height: 0.08,
                material: Materials3D.satin(
                    UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
                    roughness: 0.4,
                    metalness: 0.7
                )
            )
            nail.position = SCNVector3(Float(i) * 0.045 - 0.11, 0.08, 0)
            nail.name = "htNail-\(i)"
            root.addChildNode(nail)
        }
        return root
    }

    /// Soft pedigree display board.
    static func pedigreeBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPedigreeBoard"
        let board = SCNNode(geometry: SCNBox(width: 1.4, height: 1.0, length: 0.06, chamferRadius: 0.02))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.pedigreeChart
        board.geometry?.firstMaterial = mat
        board.castsShadow = true
        root.addChildNode(board)
        return root
    }

    /// Soft exam / vet table.
    static func examTable(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htExamTable"
        let top = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material
        top.position.y = 0.9
        top.castsShadow = true
        root.addChildNode(top)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let leg = softCapsule(radius: 0.04, height: 0.9, material: material)
                leg.position = SCNVector3(xSign * 0.7, 0.45, zSign * 0.28)
                root.addChildNode(leg)
            }
        }
        return root
    }

    /// Soft record shelf with binder stubs.
    static func recordShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htRecordShelf"
        let shelf = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.3, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<6 {
            let binder = SCNNode(geometry: SCNBox(width: 0.12, height: 0.35, length: 0.22, chamferRadius: 0.01))
            binder.geometry?.firstMaterial = Materials3D.fabric(
                [
                    UIColor(red: 0.55, green: 0.25, blue: 0.2, alpha: 1),
                    UIColor(red: 0.22, green: 0.35, blue: 0.5, alpha: 1),
                    UIColor(red: 0.3, green: 0.45, blue: 0.28, alpha: 1),
                    UIColor(red: 0.7, green: 0.6, blue: 0.35, alpha: 1),
                    UIColor(red: 0.4, green: 0.3, blue: 0.45, alpha: 1),
                    UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1),
                ][i]
            )
            binder.position = SCNVector3(Float(i) * 0.18 - 0.45, 0.22, 0)
            binder.name = "htBinder-\(i)"
            binder.castsShadow = true
            root.addChildNode(binder)
        }
        return root
    }

    /// Soft campfire — log ring + warm glow omni + flame card.
    static func campfire() -> SCNNode {
        let root = SCNNode()
        root.name = "htCampfire"
        for i in 0..<5 {
            let a = Float(i) / 5 * .pi * 2
            let log = softCapsule(
                radius: 0.06,
                height: 0.7,
                material: Materials3D.bark()
            )
            log.eulerAngles.z = .pi / 2
            log.eulerAngles.y = a
            log.position = SCNVector3(cos(a) * 0.25, 0.08, sin(a) * 0.25)
            root.addChildNode(log)
        }
        let flame = SCNNode(geometry: SCNPlane(width: 0.5, height: 0.7))
        let fMat = SCNMaterial()
        fMat.lightingModel = .constant
        fMat.diffuse.contents = TextureFactory3D.flameGlow
        fMat.transparency = 0.7
        fMat.blendMode = .add
        fMat.isDoubleSided = true
        fMat.writesToDepthBuffer = false
        flame.geometry?.firstMaterial = fMat
        flame.position.y = 0.45
        flame.castsShadow = false
        root.addChildNode(flame)
        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.color = UIColor(red: 1.0, green: 0.7, blue: 0.35, alpha: 1)
        light.light?.intensity = 350
        light.light?.attenuationStartDistance = 0.5
        light.light?.attenuationEndDistance = 12
        light.position.y = 0.4
        root.addChildNode(light)
        return root
    }

    /// Soft bridle loop hanging card — leather oval.
    static func bridleLoop() -> SCNNode {
        let loop = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.02))
        loop.geometry?.firstMaterial = Materials3D.leather()
        loop.eulerAngles.x = .pi / 2
        loop.name = "htBridleLoop"
        loop.castsShadow = true
        return loop
    }

    /// Soft folded saddle pad.
    static func saddlePadFold(color: UIColor = UIColor(red: 0.16, green: 0.22, blue: 0.36, alpha: 1)) -> SCNNode {
        let pad = SCNNode(geometry: SCNBox(width: 0.7, height: 0.1, length: 0.55, chamferRadius: 0.03))
        let mat = Materials3D.fabric(color)
        mat.diffuse.contents = TextureFactory3D.saddlePadQuilt
        pad.geometry?.firstMaterial = mat
        pad.name = "htSaddlePadFold"
        pad.castsShadow = true
        return pad
    }

    /// Soft bit display board with metal hooks.
    static func bitBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBitBoard"
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.7, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<6 {
            let hook = softCapsule(
                radius: 0.015,
                height: 0.12,
                material: Materials3D.satin(
                    UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
                    roughness: 0.4,
                    metalness: 0.5,
                    map: TextureFactory3D.bitMetal
                )
            )
            hook.eulerAngles.x = .pi / 2
            hook.position = SCNVector3(Float(i % 3) * 0.35 - 0.35, Float(i / 3) * 0.25 - 0.1, 0.08)
            hook.name = "htBitHook-\(i)"
            root.addChildNode(hook)
        }
        return root
    }

    /// Soft boot rack — shelf + boot silhouettes.
    static func bootRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBootRack"
        let shelf = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.4, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material
        shelf.position.y = 0.35
        shelf.castsShadow = true
        root.addChildNode(shelf)
        for i in 0..<2 {
            let boot = SCNNode(geometry: SCNBox(width: 0.18, height: 0.4, length: 0.28, chamferRadius: 0.03))
            boot.geometry?.firstMaterial = Materials3D.leather()
            boot.position = SCNVector3(Float(i) * 0.4 - 0.2, 0.2, 0)
            boot.name = "htBoot-\(i)"
            boot.castsShadow = true
            root.addChildNode(boot)
        }
        return root
    }

    /// Soft leather strap hang.
    static func leatherStrap() -> SCNNode {
        let strap = SCNNode(geometry: SCNBox(width: 0.08, height: 0.7, length: 0.03, chamferRadius: 0.01))
        let mat = Materials3D.leather()
        mat.diffuse.contents = TextureFactory3D.leather
        strap.geometry?.firstMaterial = mat
        strap.name = "htLeatherStrap"
        strap.castsShadow = true
        return strap
    }

    /// Soft tack trunk chest.
    static func tackTrunk(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let trunk = SCNNode(geometry: SCNBox(width: 1.1, height: 0.55, length: 0.6, chamferRadius: 0.04))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.crateWood
        trunk.geometry?.firstMaterial = mat
        trunk.position.y = 0.275
        trunk.name = "htTackTrunk"
        trunk.castsShadow = true
        // Soft metal latch
        let latch = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.04, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.45,
            metalness: 0.4
        )
        latch.position = SCNVector3(0, 0.55, 0.32)
        trunk.addChildNode(latch)
        return trunk
    }

    /// Soft hose reel — post + spool + hose loop.
    static func hoseReel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htHoseReel"
        let post = fencePost(height: 1.2, radius: 0.05, material: material)
        root.addChildNode(post)
        let spool = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.06))
        spool.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.35, green: 0.4, blue: 0.45, alpha: 1),
            roughness: 0.55,
            metalness: 0.3
        )
        spool.eulerAngles.x = .pi / 2
        spool.position = SCNVector3(0.15, 0.9, 0)
        spool.name = "htHoseSpool"
        spool.castsShadow = true
        root.addChildNode(spool)
        let hose = softCapsule(radius: 0.025, height: 1.4, material: Materials3D.rope())
        hose.eulerAngles.z = .pi / 2
        hose.position = SCNVector3(0.7, 0.4, 0)
        root.addChildNode(hose)
        return root
    }

    /// Soft shampoo shelf — board + bottle stubs.
    static func shampooShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htShampooShelf"
        let board = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.3, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<4 {
            let bottle = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.18))
            bottle.geometry?.firstMaterial = Materials3D.satin(
                [
                    UIColor(red: 0.3, green: 0.55, blue: 0.7, alpha: 1),
                    UIColor(red: 0.7, green: 0.45, blue: 0.3, alpha: 1),
                    UIColor(red: 0.4, green: 0.6, blue: 0.35, alpha: 1),
                    UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1),
                ][i],
                roughness: 0.4,
                metalness: 0.1
            )
            bottle.position = SCNVector3(Float(i) * 0.22 - 0.33, 0.13, 0)
            bottle.name = "htShampooBottle-\(i)"
            bottle.castsShadow = true
            root.addChildNode(bottle)
        }
        return root
    }

    /// Soft drain grate — metal grid card.
    static func drainGrate() -> SCNNode {
        let grate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.04, length: 0.5, chamferRadius: 0.01))
        let mat = Materials3D.satin(
            UIColor(red: 0.4, green: 0.42, blue: 0.45, alpha: 1),
            roughness: 0.55,
            metalness: 0.45,
            map: TextureFactory3D.drainGrate
        )
        grate.geometry?.firstMaterial = mat
        grate.name = "htDrainGrate"
        grate.castsShadow = false
        return grate
    }

    /// Soft barrel prop — cylinder with painted stripe bands.
    static func barrelProp(stripeIndex: Int = 0) -> SCNNode {
        let root = SCNNode()
        root.name = "htBarrelProp"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.38, height: 0.95))
        (body.geometry as? SCNCylinder)?.radialSegmentCount = 20
        let mat = Materials3D.satin(
            UIColor(red: 0.55, green: 0.28, blue: 0.18, alpha: 1),
            roughness: 0.75,
            metalness: 0.05,
            map: TextureFactory3D.barrelStripe
        )
        body.geometry?.firstMaterial = mat
        body.position.y = 0.475
        body.castsShadow = true
        root.addChildNode(body)
        // Soft rim rings
        for y: Float in [0.08, 0.87] {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.39, pipeRadius: 0.025))
            ring.geometry?.firstMaterial = Materials3D.satin(
                UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1),
                roughness: 0.5,
                metalness: 0.35
            )
            ring.position.y = y
            ring.name = "htBarrelRim"
            root.addChildNode(ring)
        }
        _ = stripeIndex // reserved for future color variants
        return root
    }

    /// Soft jump standard (wing upright).
    static func jumpStandard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htJumpStandard"
        let upright = softCapsule(radius: 0.06, height: 1.6, material: material)
        upright.position.y = 0.8
        root.addChildNode(upright)
        let base = SCNNode(geometry: SCNBox(width: 0.5, height: 0.1, length: 0.35, chamferRadius: 0.02))
        base.geometry?.firstMaterial = material
        base.position.y = 0.05
        base.castsShadow = true
        root.addChildNode(base)
        // Soft wing panel
        let wing = SCNNode(geometry: SCNBox(width: 0.08, height: 1.2, length: 0.6, chamferRadius: 0.02))
        wing.geometry?.firstMaterial = material
        wing.position = SCNVector3(0, 0.7, 0.35)
        wing.castsShadow = true
        root.addChildNode(wing)
        return root
    }

    /// Soft jump oxer — two standards + paired rails.
    static func jumpOxer(
        width: Float = 3.0,
        spread: CGFloat = 0.5,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htJumpOxer"
        for xSign: Float in [-1, 1] {
            let std = jumpStandard(material: material)
            std.position = SCNVector3(xSign * width * 0.5, 0, 0)
            root.addChildNode(std)
        }
        for (i, zOff) in [0.0, Float(spread)].enumerated() {
            let rail = softRailBar(length: CGFloat(width - 0.2), radius: 0.07, material: material)
            rail.geometry?.firstMaterial?.diffuse.contents = TextureFactory3D.jumpRail
            rail.position = SCNVector3(0, 0.85, zOff)
            rail.name = "htJumpRail-\(i)"
            root.addChildNode(rail)
        }
        return root
    }

    /// Soft dressage letter marker — post + board.
    static func dressageLetter(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htDressageLetter-\(index)"
        let post = fencePost(height: 1.1, radius: 0.05, material: material)
        root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.45, height: 0.45, length: 0.06, chamferRadius: 0.02))
        let bMat = Materials3D.wood(UIColor(red: 0.85, green: 0.82, blue: 0.72, alpha: 1))
        bMat.diffuse.contents = TextureFactory3D.dressageLetterFace
        board.geometry?.firstMaterial = bMat
        board.position = SCNVector3(0, 1.15, 0)
        board.castsShadow = true
        root.addChildNode(board)
        return root
    }

    /// Soft arena mirror — framed reflective plane.
    static func arenaMirror() -> SCNNode {
        let root = SCNNode()
        root.name = "htArenaMirror"
        let frame = SCNNode(geometry: SCNBox(width: 2.2, height: 1.6, length: 0.1, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = Materials3D.wood()
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 2.0, height: 1.4, length: 0.04, chamferRadius: 0.01))
        let gMat = SCNMaterial()
        gMat.lightingModel = .physicallyBased
        gMat.diffuse.contents = UIColor(red: 0.75, green: 0.82, blue: 0.88, alpha: 1)
        gMat.roughness.contents = NSNumber(value: 0.12)
        gMat.metalness.contents = NSNumber(value: 0.55)
        glass.geometry?.firstMaterial = gMat
        glass.position.z = 0.04
        glass.name = "htMirrorGlass"
        root.addChildNode(glass)
        return root
    }

    /// Soft judges booth — table + canopy + stools.
    static func judgesBooth(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htJudgesBooth"
        let table = SCNNode(geometry: SCNBox(width: 2.2, height: 0.1, length: 0.8, chamferRadius: 0.02))
        table.geometry?.firstMaterial = material
        table.position.y = 0.85
        table.castsShadow = true
        root.addChildNode(table)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 0.85, material: material)
            leg.position = SCNVector3(xSign * 0.9, 0.42, 0.3)
            root.addChildNode(leg)
            let leg2 = softCapsule(radius: 0.04, height: 0.85, material: material)
            leg2.position = SCNVector3(xSign * 0.9, 0.42, -0.3)
            root.addChildNode(leg2)
        }
        let canopy = awningCard(width: 2.4, depth: 1.2, color: UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1))
        canopy.position.y = 2.0
        root.addChildNode(canopy)
        return root
    }

    /// Soft entry cone — chamfered traffic cone, ranch accent color.
    static func entryCone(color: UIColor = UIColor(red: 0.85, green: 0.45, blue: 0.2, alpha: 1)) -> SCNNode {
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.04, bottomRadius: 0.22, height: 0.55))
        cone.geometry?.firstMaterial = Materials3D.matte(color, roughness: 0.85)
        cone.position.y = 0.275
        cone.name = "htEntryCone"
        cone.castsShadow = true
        return cone
    }

    /// Soft race rail banner — post + hanging fabric card.
    static func raceBanner(color: UIColor = UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1)) -> SCNNode {
        let root = SCNNode()
        root.name = "htRaceBanner"
        let post = fencePost(height: 1.8, radius: 0.045)
        root.addChildNode(post)
        let cloth = SCNNode(geometry: SCNPlane(width: 0.7, height: 0.9))
        let mat = Materials3D.fabric(color)
        mat.diffuse.contents = TextureFactory3D.flagFabric
        mat.isDoubleSided = true
        cloth.geometry?.firstMaterial = mat
        cloth.position = SCNVector3(0.4, 1.3, 0)
        cloth.castsShadow = false
        cloth.name = "htBannerCloth"
        root.addChildNode(cloth)
        return root
    }

    /// Soft well sweep arm — post + pivoting beam + counterweight.
    static func wellSweep(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWellSweep"
        let post = softCapsule(radius: 0.08, height: 2.2, material: material)
        post.position.y = 1.1
        root.addChildNode(post)
        let beam = softCapsule(radius: 0.06, height: 2.8, material: material)
        beam.eulerAngles.z = .pi / 2 + 0.25
        beam.position = SCNVector3(-0.4, 2.0, 0)
        root.addChildNode(beam)
        let weight = chunkyRock(radius: 0.2, squashY: 0.7, stretchZ: 0.9)
        weight.position = SCNVector3(1.0, 1.55, 0)
        weight.name = "htSweepWeight"
        root.addChildNode(weight)
        return root
    }

    /// Soft plaza fountain — stone rim + bright water disc + spout.
    static func plazaFountain() -> SCNNode {
        let root = SCNNode()
        root.name = "htPlazaFountain"
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 1.2, pipeRadius: 0.18))
        rim.geometry?.firstMaterial = Materials3D.rock
        rim.position.y = 0.25
        rim.castsShadow = true
        root.addChildNode(rim)
        let water = SCNNode(geometry: SCNCylinder(radius: 1.05, height: 0.08))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position.y = 0.22
        water.name = "htFountainFill"
        water.castsShadow = false
        root.addChildNode(water)
        let spout = softCapsule(
            radius: 0.08,
            height: 0.9,
            material: Materials3D.satin(
                UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
                roughness: 0.45,
                metalness: 0.4
            )
        )
        spout.position.y = 0.7
        root.addChildNode(spout)
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.12))
        bowl.geometry?.firstMaterial = Materials3D.rock
        bowl.position.y = 1.15
        root.addChildNode(bowl)
        return root
    }

    /// Soft market stall — posts + counter + awning.
    static func marketStall(
        awningColor: UIColor = UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1),
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htMarketStall"
        for x in [-0.9, 0.9] as [Float] {
            for z in [-0.5, 0.5] as [Float] {
                let post = fencePost(height: 2.0, radius: 0.05, material: material)
                post.position = SCNVector3(x, 0, z)
                root.addChildNode(post)
            }
        }
        let counter = SCNNode(geometry: SCNBox(width: 1.9, height: 0.12, length: 0.7, chamferRadius: 0.02))
        counter.geometry?.firstMaterial = material
        counter.position.y = 0.9
        counter.castsShadow = true
        root.addChildNode(counter)
        let awning = awningCard(width: 2.0, depth: 1.2, color: awningColor)
        awning.position.y = 1.9
        root.addChildNode(awning)
        return root
    }

    /// Soft town lamp post — pole + warm lantern head.
    static func townLampPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTownLamp"
        let pole = softCapsule(radius: 0.05, height: 2.6, material: material)
        pole.position.y = 1.3
        root.addChildNode(pole)
        let lantern = ranchLantern()
        lantern.position.y = 2.55
        root.addChildNode(lantern)
        return root
    }

    /// Soft haycock mound — dry gold cone of hay.
    static func haycock(material: SCNMaterial = Materials3D.hay()) -> SCNNode {
        let cock = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.55, height: 0.9))
        cock.geometry?.firstMaterial = material
        cock.position.y = 0.45
        cock.name = "htHaycock"
        cock.castsShadow = true
        return cock
    }

    /// Soft orchard fruit sphere.
    static func orchardFruit(color: UIColor = UIColor(red: 0.85, green: 0.25, blue: 0.22, alpha: 1)) -> SCNNode {
        let fruit = SCNNode(geometry: SCNSphere(radius: 0.08))
        (fruit.geometry as? SCNSphere)?.segmentCount = 10
        fruit.geometry?.firstMaterial = Materials3D.satin(color, roughness: 0.55, metalness: 0.05)
        fruit.name = "htOrchardFruit"
        fruit.castsShadow = true
        return fruit
    }

    /// Soft picking ladder — two rails + rungs.
    static func pickingLadder(height: CGFloat = 2.4, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPickingLadder"
        let half: Float = 0.22
        for xSign: Float in [-1, 1] {
            let rail = softCapsule(radius: 0.035, height: height, material: material)
            rail.position = SCNVector3(xSign * half, Float(height) * 0.5, 0)
            root.addChildNode(rail)
        }
        let steps = Int(height / 0.35)
        for i in 0..<steps {
            let rung = softRailBar(length: 0.5, radius: 0.025, material: material)
            rung.position.y = Float(i) * 0.35 + 0.2
            root.addChildNode(rung)
        }
        return root
    }

    /// Soft harvest basket — woven bowl.
    static func harvestBasket() -> SCNNode {
        let root = SCNNode()
        root.name = "htHarvestBasket"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.28))
        (bowl.geometry as? SCNCylinder)?.radialSegmentCount = 14
        let mat = Materials3D.matte(
            UIColor(red: 0.72, green: 0.55, blue: 0.32, alpha: 1),
            roughness: 0.9,
            map: TextureFactory3D.basketWeave
        )
        bowl.geometry?.firstMaterial = mat
        bowl.position.y = 0.14
        bowl.castsShadow = true
        root.addChildNode(bowl)
        // Soft fruit fill
        for i in 0..<3 {
            let f = orchardFruit()
            f.position = SCNVector3(Float(i - 1) * 0.08, 0.28, 0)
            f.scale = SCNVector3(0.7, 0.7, 0.7)
            root.addChildNode(f)
        }
        return root
    }

    /// Soft mossy fallen log — bark cylinder with moss multiply.
    static func mossyLog(length: CGFloat = 1.6, material: SCNMaterial = Materials3D.bark()) -> SCNNode {
        let root = SCNNode()
        root.name = "htMossyLog"
        let log = SCNNode(geometry: SCNCapsule(capRadius: 0.18, height: length))
        let mat = material
        mat.multiply.contents = UIColor(red: 0.45, green: 0.62, blue: 0.38, alpha: 1)
        mat.diffuse.contents = TextureFactory3D.mossBark
        log.geometry?.firstMaterial = mat
        log.eulerAngles.z = .pi / 2
        log.position.y = 0.15
        log.castsShadow = true
        root.addChildNode(log)
        return root
    }

    /// Soft mushroom cluster — cream/brown caps on stems.
    static func mushroomCluster(count: Int = 3) -> SCNNode {
        let root = SCNNode()
        root.name = "htMushroomCluster"
        for i in 0..<count {
            let stem = softCapsule(
                radius: 0.025,
                height: CGFloat(0.12 + Double(i) * 0.04),
                material: Materials3D.matte(UIColor(red: 0.88, green: 0.82, blue: 0.68, alpha: 1), roughness: 0.9)
            )
            stem.position = SCNVector3(Float(i) * 0.1 - 0.1, Float(0.08 + Double(i) * 0.02), Float(i % 2) * 0.05)
            root.addChildNode(stem)
            let cap = SCNNode(geometry: SCNSphere(radius: CGFloat(0.07 + Double(i) * 0.015)))
            (cap.geometry as? SCNSphere)?.segmentCount = 10
            let capMat = Materials3D.matte(
                UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1),
                roughness: 0.85,
                map: TextureFactory3D.mushroomCap
            )
            cap.geometry?.firstMaterial = capMat
            cap.scale = SCNVector3(1.2, 0.55, 1.2)
            cap.position = SCNVector3(stem.position.x, stem.position.y + 0.08, stem.position.z)
            cap.name = "htMushroomCap-\(i)"
            cap.castsShadow = true
            root.addChildNode(cap)
        }
        return root
    }

    /// Soft owl perch — branch stub + small silhouette sphere.
    static func owlPerch(material: SCNMaterial = Materials3D.bark()) -> SCNNode {
        let root = SCNNode()
        root.name = "htOwlPerch"
        let branch = softCapsule(radius: 0.04, height: 0.7, material: material)
        branch.eulerAngles.z = .pi / 2
        root.addChildNode(branch)
        let owl = SCNNode(geometry: SCNSphere(radius: 0.12))
        (owl.geometry as? SCNSphere)?.segmentCount = 10
        owl.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.45, green: 0.38, blue: 0.28, alpha: 1),
            roughness: 0.9
        )
        owl.scale = SCNVector3(0.85, 1.15, 0.9)
        owl.position = SCNVector3(0, 0.15, 0)
        owl.name = "htOwl"
        owl.castsShadow = true
        root.addChildNode(owl)
        return root
    }

    /// Soft tree stump — short bark cylinder with cut top.
    static func treeStump(material: SCNMaterial = Materials3D.bark()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTreeStump"
        let stump = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.45))
        (stump.geometry as? SCNCylinder)?.radialSegmentCount = 16
        let mat = material
        mat.diffuse.contents = TextureFactory3D.mossBark
        stump.geometry?.firstMaterial = mat
        stump.position.y = 0.22
        stump.castsShadow = true
        root.addChildNode(stump)
        let top = SCNNode(geometry: SCNCylinder(radius: 0.26, height: 0.04))
        top.geometry?.firstMaterial = Materials3D.wood(UIColor(red: 0.7, green: 0.58, blue: 0.4, alpha: 1))
        top.geometry?.firstMaterial?.diffuse.contents = TextureFactory3D.woodEndGrain
        top.position.y = 0.46
        root.addChildNode(top)
        return root
    }

    /// Soft beach umbrella — pole + conical canopy.
    static func beachUmbrella(color: UIColor = UIColor(red: 0.22, green: 0.42, blue: 0.55, alpha: 1)) -> SCNNode {
        let root = SCNNode()
        root.name = "htBeachUmbrella"
        let pole = softCapsule(radius: 0.035, height: 2.2, material: Materials3D.wood())
        pole.position.y = 1.1
        root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.1, height: 0.45))
        let cMat = Materials3D.fabric(color)
        cMat.diffuse.contents = TextureFactory3D.umbrellaCanopy(base: color)
        canopy.geometry?.firstMaterial = cMat
        canopy.position.y = 2.15
        canopy.castsShadow = true
        canopy.name = "htUmbrellaCanopy"
        root.addChildNode(canopy)
        return root
    }

    /// Soft seashell — flattened ellipsoid.
    static func seashell() -> SCNNode {
        let shell = SCNNode(geometry: SCNSphere(radius: 0.08))
        (shell.geometry as? SCNSphere)?.segmentCount = 10
        shell.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.92, green: 0.88, blue: 0.80, alpha: 1),
            roughness: 0.7,
            map: TextureFactory3D.seashell
        )
        shell.scale = SCNVector3(1.2, 0.35, 1.0)
        shell.name = "htSeashell"
        shell.castsShadow = false
        return shell
    }

    /// Soft tide pool — rock ring + bright water disc.
    static func tidePool(radius: CGFloat = 0.5) -> SCNNode {
        let root = SCNNode()
        root.name = "htTidePool"
        let ring = chunkyRock(radius: radius * 1.1, squashY: 0.35, stretchZ: 1.15)
        ring.position.y = 0.05
        root.addChildNode(ring)
        let water = SCNNode(geometry: SCNCylinder(radius: radius * 0.7, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.water()
        water.position.y = 0.08
        water.name = "htTidePoolWater"
        water.castsShadow = false
        root.addChildNode(water)
        return root
    }

    /// Soft beach towel — flat striped card.
    static func beachTowel(color: UIColor) -> SCNNode {
        let towel = SCNNode(geometry: SCNBox(width: 0.7, height: 0.02, length: 1.3, chamferRadius: 0.01))
        let mat = Materials3D.fabric(color)
        mat.diffuse.contents = TextureFactory3D.towelStripe(base: color)
        towel.geometry?.firstMaterial = mat
        towel.name = "htBeachTowel"
        towel.castsShadow = false
        return towel
    }

    /// Soft stall name plate — wood board with soft engraved wash.
    static func stallNamePlate(index: Int = 0, material: SCNMaterial? = nil) -> SCNNode {
        let mat = material ?? {
            let m = Materials3D.wood(UIColor(red: 0.62, green: 0.48, blue: 0.32, alpha: 1))
            m.diffuse.contents = TextureFactory3D.stallPlate
            return m
        }()
        let plate = SCNNode(geometry: SCNBox(width: 0.7, height: 0.28, length: 0.05, chamferRadius: 0.015))
        plate.geometry?.firstMaterial = mat
        plate.name = "htStallPlate-\(index)"
        plate.castsShadow = true
        return plate
    }

    /// Soft feed tub — wide low cylinder.
    static func feedTub(color: UIColor = UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1)) -> SCNNode {
        let root = SCNNode()
        root.name = "htFeedTub"
        let tub = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.22))
        (tub.geometry as? SCNCylinder)?.radialSegmentCount = 18
        tub.geometry?.firstMaterial = Materials3D.satin(color, roughness: 0.55, metalness: 0.25)
        tub.position.y = 0.11
        tub.castsShadow = true
        root.addChildNode(tub)
        let feed = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.06))
        feed.geometry?.firstMaterial = Materials3D.hay()
        feed.position.y = 0.2
        feed.name = "htTubFeed"
        root.addChildNode(feed)
        return root
    }

    /// Soft tack peg rail — board + peg stubs.
    static func tackPegRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTackPegRail"
        let board = SCNNode(geometry: SCNBox(width: 1.6, height: 0.12, length: 0.06, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material
        board.castsShadow = true
        root.addChildNode(board)
        for i in 0..<5 {
            let peg = softCapsule(radius: 0.02, height: 0.14, material: material)
            peg.eulerAngles.x = .pi / 2
            peg.position = SCNVector3(Float(i) * 0.32 - 0.64, 0, 0.08)
            peg.name = "htTackPeg-\(i)"
            root.addChildNode(peg)
        }
        return root
    }

    /// Soft blanket rack — vertical posts + bars with fabric hang.
    static func blanketRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBlanketRack"
        for xSign: Float in [-1, 1] {
            let post = fencePost(height: 1.5, radius: 0.05, material: material)
            post.position = SCNVector3(xSign * 0.55, 0, 0)
            root.addChildNode(post)
        }
        for (i, y) in [0.6, 1.0, 1.35].enumerated() {
            let bar = softRailBar(length: 1.2, radius: 0.035, material: material)
            bar.position.y = Float(y)
            root.addChildNode(bar)
            if i < 2 {
                let blanket = SCNNode(geometry: SCNBox(width: 0.9, height: 0.55, length: 0.04, chamferRadius: 0.01))
                blanket.geometry?.firstMaterial = Materials3D.fabric(
                    i == 0
                        ? UIColor(red: 0.22, green: 0.35, blue: 0.48, alpha: 1)
                        : UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1)
                )
                blanket.position = SCNVector3(0, Float(y) - 0.25, 0.05)
                blanket.name = "htBlanket-\(i)"
                blanket.castsShadow = true
                root.addChildNode(blanket)
            }
        }
        return root
    }

    /// Soft pitchfork — handle + metal tines.
    static func pitchfork() -> SCNNode {
        let root = SCNNode()
        root.name = "htPitchfork"
        let wood = Materials3D.wood(UIColor(red: 0.55, green: 0.4, blue: 0.25, alpha: 1))
        let handle = softCapsule(radius: 0.03, height: 1.5, material: wood)
        handle.position.y = 0.75
        root.addChildNode(handle)
        let metal = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.45,
            metalness: 0.45
        )
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.04, chamferRadius: 0.01))
        head.geometry?.firstMaterial = metal
        head.position.y = 1.52
        head.name = "htForkMetal"
        root.addChildNode(head)
        for i in 0..<4 {
            let tine = softCapsule(radius: 0.012, height: 0.28, material: metal)
            tine.position = SCNVector3(Float(i) * 0.09 - 0.135, 1.68, 0)
            tine.name = "htForkTine-\(i)"
            root.addChildNode(tine)
        }
        return root
    }

    /// Soft raised garden bed — wood frame + dry soil fill.
    static func raisedGardenBed(
        width: CGFloat = 1.8,
        length: CGFloat = 1.1,
        height: CGFloat = 0.28,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htGardenBed"
        let frame = SCNNode(geometry: SCNBox(width: width, height: height, length: length, chamferRadius: 0.04))
        frame.geometry?.firstMaterial = material
        frame.position.y = Float(height) * 0.5
        frame.castsShadow = true
        root.addChildNode(frame)
        let soil = SCNNode(geometry: SCNBox(
            width: width - 0.12,
            height: 0.08,
            length: length - 0.12,
            chamferRadius: 0.02
        ))
        let soilMat = Materials3D.matte(
            UIColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1),
            roughness: 0.96,
            map: TextureFactory3D.gardenSoil
        )
        soilMat.lightingModel = .lambert
        soil.geometry?.firstMaterial = soilMat
        soil.position.y = Float(height) - 0.02
        soil.name = "htGardenSoil"
        root.addChildNode(soil)
        return root
    }

    /// Soft trellis arch — two posts + cross rails.
    static func trellisArch(
        width: Float = 1.6,
        height: CGFloat = 2.2,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htTrellisArch"
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: height, material: material)
            post.position = SCNVector3(xSign * width * 0.5, Float(height) * 0.5, 0)
            root.addChildNode(post)
        }
        for (i, y) in [0.6, 1.2, 1.8].enumerated() {
            let rail = softRailBar(length: CGFloat(width), radius: 0.03, material: material)
            rail.position.y = Float(y)
            rail.name = "htTrellisRail-\(i)"
            root.addChildNode(rail)
        }
        // Soft arched top bar
        let top = softRailBar(length: CGFloat(width + 0.1), radius: 0.04, material: material)
        top.position.y = Float(height)
        root.addChildNode(top)
        return root
    }

    /// Soft herb planter pot — terracotta ranch neutral.
    static func herbPlanter() -> SCNNode {
        let root = SCNNode()
        root.name = "htHerbPlanter"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.28))
        (pot.geometry as? SCNCylinder)?.radialSegmentCount = 16
        let potMat = Materials3D.matte(
            UIColor(red: 0.72, green: 0.42, blue: 0.28, alpha: 1),
            roughness: 0.9,
            map: TextureFactory3D.terracottaPot
        )
        pot.geometry?.firstMaterial = potMat
        pot.position.y = 0.14
        pot.castsShadow = true
        root.addChildNode(pot)
        let herb = foliagePuff(
            radius: 0.14,
            material: Materials3D.foliage(UIColor(red: 0.28, green: 0.52, blue: 0.30, alpha: 1))
        )
        herb.position.y = 0.32
        herb.scale = SCNVector3(0.6, 0.5, 0.6)
        root.addChildNode(herb)
        return root
    }

    /// Soft scarecrow — pole + cross + head puff (semi-cartoon HT).
    static func scarecrow(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htScarecrow"
        let pole = softCapsule(radius: 0.05, height: 1.8, material: material)
        pole.position.y = 0.9
        root.addChildNode(pole)
        let arms = softRailBar(length: 1.2, radius: 0.04, material: material)
        arms.position.y = 1.35
        root.addChildNode(arms)
        let head = SCNNode(geometry: SCNSphere(radius: 0.16))
        (head.geometry as? SCNSphere)?.segmentCount = 12
        head.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.85, green: 0.72, blue: 0.45, alpha: 1),
            roughness: 0.88
        )
        head.position.y = 1.85
        head.castsShadow = true
        root.addChildNode(head)
        let shirt = SCNNode(geometry: SCNBox(width: 0.45, height: 0.5, length: 0.25, chamferRadius: 0.04))
        shirt.geometry?.firstMaterial = Materials3D.fabric(UIColor(red: 0.55, green: 0.28, blue: 0.22, alpha: 1))
        shirt.position.y = 1.2
        shirt.castsShadow = true
        root.addChildNode(shirt)
        return root
    }

    /// Soft fruit crate — open wood box.
    static func fruitCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htFruitCrate"
        let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.4, chamferRadius: 0.02))
        let mat = material
        mat.diffuse.contents = TextureFactory3D.crateWood
        box.geometry?.firstMaterial = mat
        box.castsShadow = true
        root.addChildNode(box)
        return root
    }

    /// Soft compost bin — wood slats + mulch top.
    static func compostBin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htCompostBin"
        let bin = SCNNode(geometry: SCNBox(width: 1.0, height: 0.7, length: 0.7, chamferRadius: 0.04))
        bin.geometry?.firstMaterial = material
        bin.position.y = 0.35
        bin.castsShadow = true
        root.addChildNode(bin)
        let mulch = SCNNode(geometry: SCNBox(width: 0.88, height: 0.1, length: 0.58, chamferRadius: 0.02))
        mulch.geometry?.firstMaterial = Materials3D.matte(
            UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 1),
            roughness: 0.97,
            map: TextureFactory3D.gardenSoil
        )
        mulch.position.y = 0.72
        mulch.name = "htCompostMulch"
        root.addChildNode(mulch)
        return root
    }

    /// Soft wayfinding cairn — stacked chunky rocks.
    static func waystoneCairn(material: SCNMaterial = Materials3D.rock) -> SCNNode {
        let root = SCNNode()
        root.name = "htWaystoneCairn"
        let sizes: [(CGFloat, Float, Float)] = [
            (0.32, 0.55, 1.1),
            (0.24, 0.5, 1.0),
            (0.16, 0.45, 0.95),
        ]
        var y: Float = 0
        for (i, s) in sizes.enumerated() {
            let rock = chunkyRock(radius: s.0, squashY: s.1, stretchZ: s.2, material: material)
            rock.position.y = y + Float(s.0) * s.1
            rock.eulerAngles.y = Float(i) * 0.8
            root.addChildNode(rock)
            y += Float(s.0) * s.1 * 1.3
        }
        return root
    }

    /// Soft trail culvert — pipe + stone wing walls.
    static func trailCulvert(material: SCNMaterial = Materials3D.rock) -> SCNNode {
        let root = SCNNode()
        root.name = "htTrailCulvert"
        let pipe = SCNNode(geometry: SCNTube(innerRadius: 0.28, outerRadius: 0.35, height: 1.6))
        pipe.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1),
            roughness: 0.7,
            metalness: 0.15
        )
        pipe.eulerAngles.z = .pi / 2
        pipe.position.y = 0.2
        pipe.castsShadow = true
        root.addChildNode(pipe)
        for xSign: Float in [-1, 1] {
            let wing = chunkyRock(radius: 0.4, squashY: 0.45, stretchZ: 1.2, material: material)
            wing.position = SCNVector3(xSign * 0.95, 0.12, 0)
            root.addChildNode(wing)
        }
        return root
    }

    /// Soft boardwalk plank.
    static func boardwalkPlank(
        width: CGFloat = 0.75,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let plank = SCNNode(geometry: SCNBox(width: width, height: 0.07, length: 1.4, chamferRadius: 0.015))
        plank.geometry?.firstMaterial = material
        plank.name = "htBoardwalkPlank"
        plank.castsShadow = true
        return plank
    }

    /// Soft ranch bucket — cylinder body + rim, never Minecraft cuboid.
    static func ranchBucket(color: UIColor = UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1)) -> SCNNode {
        let root = SCNNode()
        root.name = "htBucket"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.32))
        (body.geometry as? SCNCylinder)?.radialSegmentCount = 20
        body.geometry?.firstMaterial = Materials3D.matte(color, roughness: 0.85, map: TextureFactory3D.bucketSide)
        body.position.y = 0.16
        body.castsShadow = true
        root.addChildNode(body)
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.185, pipeRadius: 0.015))
        rim.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            roughness: 0.45,
            metalness: 0.4
        )
        rim.position.y = 0.32
        rim.name = "htBucketRim"
        root.addChildNode(rim)
        return root
    }

    /// Soft porch lantern — wood frame + warm glass + omni.
    static func ranchLantern() -> SCNNode {
        let root = SCNNode()
        root.name = "htLantern"
        let frame = SCNNode(geometry: SCNBox(width: 0.18, height: 0.28, length: 0.18, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = Materials3D.wood()
        frame.castsShadow = true
        root.addChildNode(frame)
        let glass = SCNNode(geometry: SCNBox(width: 0.14, height: 0.2, length: 0.14, chamferRadius: 0.01))
        let gMat = SCNMaterial()
        gMat.lightingModel = .constant
        gMat.diffuse.contents = TextureFactory3D.lanternGlass
        gMat.transparency = 0.55
        gMat.blendMode = .add
        glass.geometry?.firstMaterial = gMat
        glass.position.y = 0.02
        glass.name = "htLanternGlass"
        root.addChildNode(glass)
        let light = SCNNode()
        light.light = SCNLight()
        light.light?.type = .omni
        light.light?.color = RanchPalette.htWarmBounce
        light.light?.intensity = 180
        light.light?.attenuationStartDistance = 0.3
        light.light?.attenuationEndDistance = 6
        light.position.y = 0.02
        root.addChildNode(light)
        return root
    }

    /// Soft wheelbarrow — pan + handles + wheel.
    static func wheelbarrow(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htWheelbarrow"
        let pan = SCNNode(geometry: SCNBox(width: 0.9, height: 0.28, length: 0.55, chamferRadius: 0.05))
        pan.geometry?.firstMaterial = material
        pan.position = SCNVector3(0, 0.35, 0)
        pan.eulerAngles.x = -0.15
        pan.castsShadow = true
        root.addChildNode(pan)
        for xSign: Float in [-1, 1] {
            let handle = softCapsule(radius: 0.03, height: 0.9, material: material)
            handle.eulerAngles.z = .pi / 2
            handle.eulerAngles.y = 0.2 * xSign
            handle.position = SCNVector3(xSign * 0.15, 0.45, -0.55)
            root.addChildNode(handle)
        }
        let wheel = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.08))
        wheel.geometry?.firstMaterial = Materials3D.satin(
            UIColor(red: 0.25, green: 0.25, blue: 0.28, alpha: 1),
            roughness: 0.6,
            metalness: 0.3
        )
        wheel.eulerAngles.z = .pi / 2
        wheel.position = SCNVector3(0, 0.22, 0.4)
        wheel.name = "htBarrowWheel"
        wheel.castsShadow = true
        root.addChildNode(wheel)
        return root
    }

    /// Soft feed sack — rounded bag volume.
    static func feedSack(material: SCNMaterial? = nil) -> SCNNode {
        let mat = material ?? Materials3D.fabric(UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 1))
        mat.diffuse.contents = TextureFactory3D.sackCloth
        let sack = SCNNode(geometry: SCNSphere(radius: 0.28))
        (sack.geometry as? SCNSphere)?.segmentCount = 16
        sack.geometry?.firstMaterial = mat
        sack.scale = SCNVector3(0.85, 0.7, 1.05)
        sack.name = "htFeedSack"
        sack.castsShadow = true
        return sack
    }

    /// Soft brush rack — post + hanging brush cards.
    static func brushRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htBrushRack"
        let post = fencePost(height: 1.3, radius: 0.045, material: material)
        root.addChildNode(post)
        let bar = softRailBar(length: 0.7, radius: 0.025, material: material)
        bar.position = SCNVector3(0.2, 1.0, 0)
        root.addChildNode(bar)
        for i in 0..<3 {
            let brush = SCNNode(geometry: SCNBox(width: 0.08, height: 0.22, length: 0.04, chamferRadius: 0.01))
            brush.geometry?.firstMaterial = Materials3D.wood(UIColor(red: 0.65, green: 0.5, blue: 0.32, alpha: 1))
            brush.position = SCNVector3(0.05 + Float(i) * 0.18, 0.85, 0.05)
            brush.name = "htBrush-\(i)"
            brush.castsShadow = true
            root.addChildNode(brush)
        }
        return root
    }

    /// Soft saddle stand — A-frame wood.
    static func saddleStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htSaddleStand"
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 1.1, material: material)
            leg.eulerAngles.z = xSign * 0.35
            leg.position = SCNVector3(xSign * 0.25, 0.5, 0)
            root.addChildNode(leg)
        }
        let top = softRailBar(length: 0.7, radius: 0.05, material: material)
        top.position.y = 1.0
        root.addChildNode(top)
        return root
    }

    /// Soft picnic bench — seat + back + legs.
    static func picnicBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htPicnicBench"
        let seat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.08, length: 0.4, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = material
        seat.geometry?.firstMaterial?.diffuse.contents = TextureFactory3D.woodEndGrain
        seat.position.y = 0.45
        seat.castsShadow = true
        root.addChildNode(seat)
        let back = SCNNode(geometry: SCNBox(width: 1.6, height: 0.45, length: 0.06, chamferRadius: 0.015))
        back.geometry?.firstMaterial = material
        back.position = SCNVector3(0, 0.72, -0.18)
        back.castsShadow = true
        root.addChildNode(back)
        for xSign: Float in [-1, 1] {
            let leg = softCapsule(radius: 0.04, height: 0.45, material: material)
            leg.position = SCNVector3(xSign * 0.6, 0.22, 0)
            root.addChildNode(leg)
        }
        return root
    }

    /// Soft trail mile marker post + sign board.
    static func trailMarker(labelIndex: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode()
        root.name = "htTrailMarker"
        let post = fencePost(height: 1.1, radius: 0.05, material: material)
        root.addChildNode(post)
        let sign = SCNNode(geometry: SCNBox(width: 0.45, height: 0.28, length: 0.05, chamferRadius: 0.015))
        let sMat = Materials3D.wood(UIColor(red: 0.7, green: 0.62, blue: 0.45, alpha: 1))
        sMat.diffuse.contents = TextureFactory3D.signBoard
        sign.geometry?.firstMaterial = sMat
        sign.position = SCNVector3(0.28, 0.9, 0)
        sign.name = "htMarkerSign-\(labelIndex)"
        sign.castsShadow = true
        root.addChildNode(sign)
        return root
    }

    /// Soft window flower box — chamfered trough for blooms.
    static func windowBox(
        width: CGFloat = 0.7,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let box = SCNNode(geometry: SCNBox(width: width, height: 0.18, length: 0.28, chamferRadius: 0.03))
        box.geometry?.firstMaterial = material
        box.name = "htWindowBox"
        box.castsShadow = true
        return box
    }

    /// Soft door/loft frame — two posts + lintel.
    static func doorFrame(
        width: CGFloat = 1.5,
        height: CGFloat = 2.0,
        material: SCNMaterial = Materials3D.wood()
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htDoorFrame"
        let half = Float(width) * 0.5
        for xSign: Float in [-1, 1] {
            let post = softCapsule(radius: 0.05, height: height, material: material)
            post.position = SCNVector3(xSign * half, Float(height) * 0.5, 0)
            root.addChildNode(post)
        }
        let lintel = SCNNode(geometry: SCNBox(width: width + 0.15, height: 0.1, length: 0.1, chamferRadius: 0.02))
        lintel.geometry?.firstMaterial = material
        lintel.position.y = Float(height)
        lintel.castsShadow = true
        root.addChildNode(lintel)
        return root
    }

    /// Soft shop awning — angled fabric card with pole supports.
    static func awningCard(
        width: CGFloat = 2.6,
        depth: CGFloat = 1.0,
        color: UIColor = UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1)
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htAwning"
        let mat = Materials3D.fabric(color)
        mat.diffuse.contents = TextureFactory3D.awningStripe(base: color)
        let cloth = SCNNode(geometry: SCNBox(width: width, height: 0.06, length: depth, chamferRadius: 0.02))
        cloth.geometry?.firstMaterial = mat
        cloth.eulerAngles.x = -0.35
        cloth.position.y = 0.15
        cloth.castsShadow = true
        root.addChildNode(cloth)
        let poleMat = Materials3D.wood()
        for xSign: Float in [-1, 1] {
            let pole = softCapsule(radius: 0.03, height: 0.9, material: poleMat)
            pole.position = SCNVector3(xSign * Float(width) * 0.42, -0.2, Float(depth) * 0.35)
            root.addChildNode(pole)
        }
        return root
    }

    /// Soft weather vane — pole + arrow + N marker.
    static func weatherVane(material: SCNMaterial = Materials3D.satin(
        UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1),
        roughness: 0.55,
        metalness: 0.25
    )) -> SCNNode {
        let root = SCNNode()
        root.name = "htWeatherVane"
        let pole = softCapsule(radius: 0.025, height: 0.9, material: material)
        pole.position.y = 0.45
        root.addChildNode(pole)
        let arrow = SCNNode(geometry: SCNBox(width: 0.7, height: 0.05, length: 0.08, chamferRadius: 0.015))
        arrow.geometry?.firstMaterial = material
        arrow.position.y = 0.85
        arrow.castsShadow = true
        root.addChildNode(arrow)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.06, height: 0.16))
        tip.geometry?.firstMaterial = material
        tip.eulerAngles.z = -.pi / 2
        tip.position = SCNVector3(0.4, 0.85, 0)
        root.addChildNode(tip)
        let n = SCNNode(geometry: SCNBox(width: 0.08, height: 0.14, length: 0.04, chamferRadius: 0.01))
        n.geometry?.firstMaterial = material
        n.position = SCNVector3(0, 1.05, 0)
        root.addChildNode(n)
        return root
    }

    /// Soft foam card — double-sided plane for water edges.
    static func foamCard(width: CGFloat = 0.6, height: CGFloat = 0.3, material: SCNMaterial) -> SCNNode {
        let plane = SCNPlane(width: width, height: height)
        let n = SCNNode(geometry: plane)
        n.geometry?.firstMaterial = material
        n.geometry?.firstMaterial?.isDoubleSided = true
        n.name = "htFoamCard"
        n.castsShadow = false
        return n
    }

    /// Soft lily pad disc — flat charming pad, never Minecraft tile.
    static func lilyPad(radius: CGFloat = 0.28, material: SCNMaterial? = nil) -> SCNNode {
        let mat = material ?? {
            let m = SCNMaterial()
            m.lightingModel = .lambert
            m.diffuse.contents = TextureFactory3D.lilyPad
            m.roughness.contents = NSNumber(value: 0.9)
            m.metalness.contents = NSNumber(value: 0.0)
            m.multiply.contents = RanchPalette.htFoliageMultiply
            return m
        }()
        let disc = SCNNode(geometry: SCNCylinder(radius: radius, height: 0.02))
        (disc.geometry as? SCNCylinder)?.radialSegmentCount = 20
        disc.geometry?.firstMaterial = mat
        disc.name = "htLilyPad"
        disc.castsShadow = false
        return disc
    }

    /// Soft picket run — short charming lawn posts with pointed tops.
    static func picketRun(
        count: Int = 8,
        spacing: Float = 0.4,
        material: SCNMaterial = Materials3D.wood(UIColor(red: 0.78, green: 0.72, blue: 0.58, alpha: 1))
    ) -> SCNNode {
        let root = SCNNode()
        root.name = "htPicketRun"
        let start = -Float(count - 1) * spacing * 0.5
        for i in 0..<count {
            let picket = SCNNode(geometry: SCNBox(width: 0.08, height: 0.85, length: 0.05, chamferRadius: 0.015))
            picket.geometry?.firstMaterial = material
            picket.position = SCNVector3(start + Float(i) * spacing, 0.42, 0)
            picket.castsShadow = true
            picket.name = "htPicket-\(i)"
            root.addChildNode(picket)
            let tip = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.05, height: 0.12))
            tip.geometry?.firstMaterial = material
            tip.position = SCNVector3(start + Float(i) * spacing, 0.9, 0)
            tip.castsShadow = true
            root.addChildNode(tip)
        }
        let rail = softRailBar(length: CGFloat(Float(count - 1) * spacing + 0.2), radius: 0.025, material: material)
        rail.position.y = 0.35
        root.addChildNode(rail)
        return root
    }

    /// Organic tapered grass blade (wide base → tip) — not a rectangular card.
    static func taperedBlade(width: CGFloat, height: CGFloat, material: SCNMaterial, curve: Float = 0.12) -> SCNNode {
        let hw = Float(width) * 0.5
        let tip = Float(width) * 0.06
        let h = Float(height)
        let bend = curve * h
        let verts: [SCNVector3] = [
            SCNVector3(-hw, 0, 0),
            SCNVector3(hw, 0, 0),
            SCNVector3(tip + bend * 0.3, h, bend),
            SCNVector3(-tip + bend * 0.3, h, bend),
            SCNVector3(-hw * 0.55, h * 0.45, bend * 0.4),
            SCNVector3(hw * 0.55, h * 0.45, bend * 0.4),
        ]
        let normals = [SCNVector3](repeating: SCNVector3(0, 0, 1), count: verts.count)
        let uvs: [CGPoint] = [
            CGPoint(x: 0, y: 0), CGPoint(x: 1, y: 0),
            CGPoint(x: 0.85, y: 1), CGPoint(x: 0.15, y: 1),
            CGPoint(x: 0.2, y: 0.45), CGPoint(x: 0.8, y: 0.45),
        ]
        let indices: [Int32] = [
            0, 1, 5, 0, 5, 4,
            4, 5, 2, 4, 2, 3,
        ]
        let src = SCNGeometrySource(vertices: verts)
        let nrm = SCNGeometrySource(normals: normals)
        let uvData = uvs.withUnsafeBufferPointer { Data(buffer: $0) }
        let uvSrc = SCNGeometrySource(
            data: uvData,
            semantic: .texcoord,
            vectorCount: uvs.count,
            usesFloatComponents: true,
            componentsPerVector: 2,
            bytesPerComponent: MemoryLayout<CGFloat>.size,
            dataOffset: 0,
            dataStride: MemoryLayout<CGPoint>.stride
        )
        let elem = SCNGeometryElement(indices: indices, primitiveType: .triangles)
        let geo = SCNGeometry(sources: [src, nrm, uvSrc], elements: [elem])
        material.isDoubleSided = true
        geo.firstMaterial = material
        let n = SCNNode(geometry: geo)
        n.castsShadow = true
        return n
    }

    // MARK: - HT Weathervane / WaterTower / FlagPole / Wheelbarrow densify helpers

    static func weathervanePole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWeathervanePoleGeo"
        let pole = softCapsule(radius: 0.05, height: 3.2, material: material)
        pole.position.y = 1.6; pole.castsShadow = true; root.addChildNode(pole)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.12))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.06; root.addChildNode(base)
        return root
    }
    static func weathervaneArrow() -> SCNNode {
        let root = SCNNode(); root.name = "htWeathervaneArrowGeo"
        let shaft = SCNNode(geometry: SCNBox(width: 0.9, height: 0.04, length: 0.04, chamferRadius: 0.008))
        shaft.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.45, metalness: 0.35)
        shaft.castsShadow = true; root.addChildNode(shaft)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.08, height: 0.18))
        tip.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.5, metalness: 0.25)
        tip.eulerAngles.z = -.pi / 2; tip.position.x = 0.5; root.addChildNode(tip)
        let tail = SCNNode(geometry: SCNBox(width: 0.22, height: 0.18, length: 0.02, chamferRadius: 0.005))
        tail.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.5, metalness: 0.25)
        tail.position.x = -0.45; root.addChildNode(tail)
        return root
    }
    static func weathervaneHorseOrnament() -> SCNNode {
        let root = SCNNode(); root.name = "htWeathervaneHorseGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.35, height: 0.18, length: 0.1, chamferRadius: 0.03))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.6, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.5, metalness: 0.3)
        body.castsShadow = true; root.addChildNode(body)
        let head = SCNNode(geometry: SCNBox(width: 0.12, height: 0.14, length: 0.08, chamferRadius: 0.02))
        head.geometry?.firstMaterial = body.geometry?.firstMaterial
        head.position = SCNVector3(0.2, 0.08, 0); root.addChildNode(head)
        return root
    }
    static func weathervaneN(index: Int = 0) -> SCNNode {
        let letters = ["N", "E", "S", "W"]
        let root = SCNNode(); root.name = "htVaneCardinal-\(letters[index % 4])"
        let card = SCNNode(geometry: SCNBox(width: 0.12, height: 0.14, length: 0.02, chamferRadius: 0.005))
        card.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.7, blue: 0.55, alpha: 1), roughness: 0.5, metalness: 0.2)
        root.addChildNode(card); return root
    }
    static func weathervaneSpinHub() -> SCNNode {
        let root = SCNNode(); root.name = "htVaneHubGeo"
        let hub = SCNNode(geometry: SCNSphere(radius: 0.06))
        hub.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.4, metalness: 0.4)
        root.addChildNode(hub); return root
    }
    static func weathervaneRoofMount(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htVaneMountGeo"
        let plate = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.35, chamferRadius: 0.015))
        plate.geometry?.firstMaterial = material; plate.castsShadow = true; root.addChildNode(plate)
        return root
    }
    static func weathervaneGuyWire(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htVaneGuy-\(index)"
        let wire = softCapsule(radius: 0.008, height: 1.6, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3))
        wire.position.y = 0.8; root.addChildNode(wire); return root
    }
    static func weathervaneShadowRing() -> SCNNode {
        let root = SCNNode(); root.name = "htVaneShadowGeo"
        let ring = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.02))
        ring.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.35), roughness: 0.98)
        ring.castsShadow = false; root.addChildNode(ring); return root
    }
    static func weathervaneLadderClip(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htVaneLadderGeo"
        for i in 0..<3 {
            let rung = SCNNode(geometry: SCNBox(width: 0.25, height: 0.03, length: 0.04, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = material
            rung.position.y = Float(i) * 0.35; root.addChildNode(rung)
        }
        return root
    }
    static func weathervaneBirdRest() -> SCNNode {
        let root = SCNNode(); root.name = "htVaneBirdRestGeo"
        let peg = softCapsule(radius: 0.015, height: 0.2, material: Materials3D.wood())
        peg.eulerAngles.z = .pi / 2; root.addChildNode(peg); return root
    }
    static func weathervaneMossBase() -> SCNNode {
        let root = SCNNode(); root.name = "htVaneMossGeo"
        let moss = SCNNode(geometry: SCNSphere(radius: 0.1))
        moss.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.97)
        moss.scale = SCNVector3(1.6, 0.3, 1.2); root.addChildNode(moss); return root
    }
    static func weathervaneFinial() -> SCNNode {
        let root = SCNNode(); root.name = "htVaneFinialGeo"
        let ball = SCNNode(geometry: SCNSphere(radius: 0.05))
        ball.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.35, metalness: 0.45)
        root.addChildNode(ball); return root
    }

    static func waterTowerLegs(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWaterTowerLegsGeo"
        for x: Float in [-0.7, 0.7] {
            for z: Float in [-0.7, 0.7] {
                let leg = softCapsule(radius: 0.06, height: 4.0, material: material)
                leg.position = SCNVector3(x, 2.0, z); leg.castsShadow = true; root.addChildNode(leg)
            }
        }
        return root
    }
    static func waterTowerTank() -> SCNNode {
        let root = SCNNode(); root.name = "htWaterTowerTankGeo"
        let tank = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 1.4))
        tank.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.58, blue: 0.62, alpha: 1), roughness: 0.55, metalness: 0.25)
        tank.position.y = 0.7; tank.castsShadow = true; root.addChildNode(tank)
        let lid = SCNNode(geometry: SCNCone(topRadius: 0.15, bottomRadius: 1.15, height: 0.35))
        lid.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.35, alpha: 1), roughness: 0.85)
        lid.position.y = 1.55; root.addChildNode(lid)
        return root
    }
    static func waterTowerCrossBrace(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTowerBrace-\(index)"
        let brace = SCNNode(geometry: SCNBox(width: 1.5, height: 0.05, length: 0.05, chamferRadius: 0.01))
        brace.geometry?.firstMaterial = material
        brace.eulerAngles.z = index % 2 == 0 ? 0.4 : -0.4
        brace.castsShadow = true; root.addChildNode(brace); return root
    }
    static func waterTowerLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTowerLadderGeo"
        for side: Float in [-0.18, 0.18] {
            let rail = softCapsule(radius: 0.025, height: 4.2, material: material)
            rail.position = SCNVector3(side, 2.1, 0.85); root.addChildNode(rail)
        }
        for i in 0..<10 {
            let rung = SCNNode(geometry: SCNBox(width: 0.4, height: 0.03, length: 0.04, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = material
            rung.position = SCNVector3(0, Float(i) * 0.4 + 0.3, 0.85); root.addChildNode(rung)
        }
        return root
    }
    static func waterTowerPipe() -> SCNNode {
        let root = SCNNode(); root.name = "htTowerPipeGeo"
        let pipe = softCapsule(radius: 0.04, height: 3.5, material: Materials3D.satin(UIColor(red: 0.5, green: 0.52, blue: 0.55, alpha: 1), roughness: 0.5, metalness: 0.35))
        pipe.position.y = 1.75; root.addChildNode(pipe)
        let spout = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 0.06, chamferRadius: 0.01))
        spout.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.52, blue: 0.55, alpha: 1), roughness: 0.5, metalness: 0.35)
        spout.position = SCNVector3(0.2, 0.15, 0); root.addChildNode(spout)
        return root
    }
    static func waterTowerValve() -> SCNNode {
        let root = SCNNode(); root.name = "htTowerValveGeo"
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.015))
        wheel.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.45, metalness: 0.3)
        root.addChildNode(wheel); return root
    }
    static func waterTowerPlatform(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTowerPlatGeo"
        let deck = SCNNode(geometry: SCNBox(width: 2.0, height: 0.08, length: 2.0, chamferRadius: 0.02))
        deck.geometry?.firstMaterial = material; deck.castsShadow = true; root.addChildNode(deck)
        return root
    }
    static func waterTowerDripPuddle() -> SCNNode {
        let root = SCNNode(); root.name = "htTowerPuddleGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.02))
        p.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.45), roughness: 0.2, metalness: 0.05)
        p.castsShadow = false; root.addChildNode(p); return root
    }
    static func waterTowerBand(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTowerBand-\(index)"
        let band = SCNNode(geometry: SCNTorus(ringRadius: 1.12, pipeRadius: 0.025))
        band.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.42, blue: 0.45, alpha: 1), roughness: 0.5, metalness: 0.4)
        band.eulerAngles.x = .pi / 2; root.addChildNode(band); return root
    }
    static func waterTowerSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTowerSignGeo"
        let sign = SCNNode(geometry: SCNBox(width: 0.6, height: 0.3, length: 0.04, chamferRadius: 0.015))
        sign.geometry?.firstMaterial = material; sign.castsShadow = true; root.addChildNode(sign)
        return root
    }
    static func waterTowerBirdNest() -> SCNNode {
        let root = SCNNode(); root.name = "htTowerNestGeo"
        let nest = SCNNode(geometry: SCNSphere(radius: 0.12))
        nest.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.38, blue: 0.28, alpha: 1), roughness: 0.95)
        nest.scale = SCNVector3(1.2, 0.5, 1.2); root.addChildNode(nest); return root
    }

    static func flagPoleShaft(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagPoleShaftGeo"
        let pole = softCapsule(radius: 0.045, height: 5.0, material: material)
        pole.position.y = 2.5; pole.castsShadow = true; root.addChildNode(pole)
        return root
    }
    static func flagCloth(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagCloth-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.25, green: 0.45, blue: 0.75, alpha: 1),
            UIColor(red: 0.85, green: 0.35, blue: 0.3, alpha: 1),
            UIColor(red: 0.95, green: 0.9, blue: 0.75, alpha: 1)
        ]
        let flag = SCNNode(geometry: SCNBox(width: 1.2, height: 0.7, length: 0.03, chamferRadius: 0.01))
        flag.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.9)
        flag.castsShadow = true; root.addChildNode(flag)
        return root
    }
    static func flagPoleBall() -> SCNNode {
        let root = SCNNode(); root.name = "htFlagBallGeo"
        let ball = SCNNode(geometry: SCNSphere(radius: 0.08))
        ball.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.8, green: 0.7, blue: 0.35, alpha: 1), roughness: 0.35, metalness: 0.45)
        root.addChildNode(ball); return root
    }
    static func flagPoleBase() -> SCNNode {
        let root = SCNNode(); root.name = "htFlagBaseGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.2))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.1; base.castsShadow = true; root.addChildNode(base)
        return root
    }
    static func flagRope() -> SCNNode {
        let root = SCNNode(); root.name = "htFlagRopeGeo"
        let rope = softCapsule(radius: 0.012, height: 4.5, material: Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.92))
        rope.position.y = 2.25; root.addChildNode(rope); return root
    }
    static func flagCleat(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagCleatGeo"
        let cleat = SCNNode(geometry: SCNBox(width: 0.18, height: 0.06, length: 0.08, chamferRadius: 0.015))
        cleat.geometry?.firstMaterial = material; root.addChildNode(cleat); return root
    }
    static func flagPennant(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPennant-\(index)"
        let p = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.2, height: 0.45))
        p.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.3, green: 0.55, blue: 0.4, alpha: 1) : UIColor(red: 0.85, green: 0.7, blue: 0.3, alpha: 1),
            roughness: 0.9)
        p.eulerAngles.z = .pi / 2; root.addChildNode(p); return root
    }
    static func flagShadowDisc() -> SCNNode {
        let root = SCNNode(); root.name = "htFlagShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.3), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }
    static func flagRingHardware() -> SCNNode {
        let root = SCNNode(); root.name = "htFlagRingGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.008))
        ring.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(ring); return root
    }
    static func flagFlowerBed(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagBed-\(index)"
        let soil = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        soil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.28, blue: 0.2, alpha: 1), roughness: 0.95)
        soil.position.y = 0.04; root.addChildNode(soil)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.45, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.14; root.addChildNode(bloom)
        return root
    }
    static func flagBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagBenchGeo"
        let seat = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.4, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.4; seat.castsShadow = true; root.addChildNode(seat)
        for x: Float in [-0.4, 0.4] {
            let leg = softCapsule(radius: 0.03, height: 0.4, material: material)
            leg.position = SCNVector3(x, 0.2, 0); root.addChildNode(leg)
        }
        return root
    }
    static func flagPathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlagPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }

    static func wheelbarrowBasin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelbarrowBasinGeo"
        let basin = SCNNode(geometry: SCNBox(width: 1.1, height: 0.35, length: 0.55, chamferRadius: 0.04))
        basin.geometry?.firstMaterial = material; basin.position.y = 0.35; basin.castsShadow = true; root.addChildNode(basin)
        return root
    }
    static func wheelbarrowWheel() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelbarrowWheelGeo"
        let tire = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.05))
        tire.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.2, blue: 0.22, alpha: 1), roughness: 0.9)
        tire.eulerAngles.y = .pi / 2; tire.castsShadow = true; root.addChildNode(tire)
        let hub = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.08))
        hub.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35)
        hub.eulerAngles.z = .pi / 2; root.addChildNode(hub)
        return root
    }
    static func wheelbarrowHandles(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelbarrowHandlesGeo"
        for z: Float in [-0.2, 0.2] {
            let h = softCapsule(radius: 0.03, height: 1.0, material: material)
            h.eulerAngles.z = .pi / 2; h.position = SCNVector3(-0.7, 0.4, z); root.addChildNode(h)
        }
        return root
    }
    static func wheelbarrowLegs(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelbarrowLegsGeo"
        for z: Float in [-0.2, 0.2] {
            let leg = softCapsule(radius: 0.025, height: 0.35, material: material)
            leg.position = SCNVector3(-0.35, 0.15, z); root.addChildNode(leg)
        }
        return root
    }
    static func wheelbarrowDirtLoad(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarDirt-\(index)"
        let dirt = SCNNode(geometry: SCNSphere(radius: CGFloat(0.12 + Double(index % 2) * 0.04)))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.95)
        dirt.scale = SCNVector3(1.3, 0.6, 1.0); root.addChildNode(dirt); return root
    }
    static func wheelbarrowHayTuft(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarHay-\(index)"
        let hay = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.15, chamferRadius: 0.03))
        hay.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(hay); return root
    }
    static func wheelbarrowRake(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBarRakeGeo"
        let handle = softCapsule(radius: 0.02, height: 1.2, material: material)
        handle.position.y = 0.6; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.08, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3)
        head.position.y = 1.2; root.addChildNode(head)
        return root
    }
    static func wheelbarrowBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htBarBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.25))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.12; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func wheelbarrowGlove(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarGlove-\(index)"
        let g = SCNNode(geometry: SCNBox(width: 0.12, height: 0.04, length: 0.18, chamferRadius: 0.02))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.92)
        root.addChildNode(g); return root
    }
    static func wheelbarrowMudTrail(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarMud-\(index)"
        let m = SCNNode(geometry: SCNSphere(radius: 0.08))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.38, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.97)
        m.scale = SCNVector3(1.5, 0.2, 1.0); root.addChildNode(m); return root
    }
    static func wheelbarrowStandBlock(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBarBlockGeo"
        let block = SCNNode(geometry: SCNBox(width: 0.3, height: 0.15, length: 0.25, chamferRadius: 0.02))
        block.geometry?.firstMaterial = material; block.position.y = 0.08; root.addChildNode(block); return root
    }


    // MARK: - HT Vegetable / Berry / Pumpkin / FarmStand densify helpers

    static func vegRaisedBed(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htVegBed-\(index)"
        let frame = SCNNode(geometry: SCNBox(width: 1.6, height: 0.25, length: 0.9, chamferRadius: 0.03))
        frame.geometry?.firstMaterial = material; frame.position.y = 0.12; frame.castsShadow = true; root.addChildNode(frame)
        let soil = SCNNode(geometry: SCNBox(width: 1.45, height: 0.08, length: 0.75, chamferRadius: 0.02))
        soil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.28, blue: 0.2, alpha: 1), roughness: 0.95)
        soil.position.y = 0.22; root.addChildNode(soil)
        return root
    }
    static func vegTomatoPlant(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTomato-\(index)"
        let stem = softCapsule(radius: 0.02, height: 0.55, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9))
        stem.position.y = 0.28; root.addChildNode(stem)
        for i in 0..<3 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.07))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.92)
            leaf.position = SCNVector3(Float(i % 2) * 0.1 - 0.05, 0.35 + Float(i) * 0.08, Float(i) * 0.04)
            leaf.scale = SCNVector3(1.4, 0.4, 1.0); root.addChildNode(leaf)
        }
        let fruit = SCNNode(geometry: SCNSphere(radius: 0.045))
        fruit.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.25, blue: 0.2, alpha: 1), roughness: 0.7)
        fruit.position = SCNVector3(0.08, 0.4, 0); root.addChildNode(fruit)
        return root
    }
    static func vegLettuceHead(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLettuce-\(index)"
        let head = SCNNode(geometry: SCNSphere(radius: 0.1))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.9)
        head.scale = SCNVector3(1.2, 0.7, 1.2); head.position.y = 0.08; root.addChildNode(head)
        return root
    }
    static func vegCarrotTop(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCarrot-\(index)"
        for i in 0..<4 {
            let blade = taperedBlade(width: 0.04, height: 0.22, material: Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.28, alpha: 1), roughness: 0.9), curve: 0.08)
            blade.eulerAngles.y = Float(i) * 0.9; root.addChildNode(blade)
        }
        return root
    }
    static func vegPepperPlant(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPepper-\(index)"
        let stem = softCapsule(radius: 0.015, height: 0.4, material: Materials3D.matte(UIColor(red: 0.32, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9))
        stem.position.y = 0.2; root.addChildNode(stem)
        let pepper = SCNNode(geometry: SCNCapsule(capRadius: 0.035, height: 0.12))
        pepper.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.85, green: 0.55, blue: 0.15, alpha: 1) : UIColor(red: 0.25, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.75)
        pepper.position.y = 0.35; root.addChildNode(pepper)
        return root
    }
    static func vegScareStick(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htVegStickGeo"
        let stick = softCapsule(radius: 0.02, height: 0.9, material: material)
        stick.position.y = 0.45; root.addChildNode(stick)
        let string = softCapsule(radius: 0.008, height: 0.4, material: Materials3D.matte(UIColor(red: 0.7, green: 0.65, blue: 0.5, alpha: 1), roughness: 0.9))
        string.eulerAngles.z = .pi / 2; string.position.y = 0.8; root.addChildNode(string)
        return root
    }
    static func vegWateringCan() -> SCNNode {
        let root = SCNNode(); root.name = "htVegCanGeo"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.22))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.58, blue: 0.6, alpha: 1), roughness: 0.5, metalness: 0.3)
        body.position.y = 0.11; body.castsShadow = true; root.addChildNode(body)
        let spout = SCNNode(geometry: SCNBox(width: 0.25, height: 0.04, length: 0.04, chamferRadius: 0.01))
        spout.geometry?.firstMaterial = body.geometry?.firstMaterial
        spout.position = SCNVector3(0.18, 0.15, 0); root.addChildNode(spout)
        return root
    }
    static func vegPathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htVegPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func vegLabelStake(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htVegLabel-\(index)"
        let stake = softCapsule(radius: 0.015, height: 0.35, material: material)
        stake.position.y = 0.18; root.addChildNode(stake)
        let tag = SCNNode(geometry: SCNBox(width: 0.14, height: 0.08, length: 0.02, chamferRadius: 0.005))
        tag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.9)
        tag.position.y = 0.32; root.addChildNode(tag)
        return root
    }
    static func vegMulchPile() -> SCNNode {
        let root = SCNNode(); root.name = "htVegMulchGeo"
        let m = SCNNode(geometry: SCNSphere(radius: 0.2))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.97)
        m.scale = SCNVector3(1.5, 0.4, 1.2); m.position.y = 0.05; root.addChildNode(m); return root
    }
    static func vegFenceSection(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htVegFenceGeo"
        return picketRun(count: 5, spacing: 0.35, material: material)
    }
    static func vegCabbage(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCabbage-\(index)"
        let c = SCNNode(geometry: SCNSphere(radius: 0.12))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.7, blue: 0.4, alpha: 1), roughness: 0.88)
        c.scale = SCNVector3(1.1, 0.75, 1.1); c.position.y = 0.09; root.addChildNode(c); return root
    }

    static func berryBush(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBerryBush-\(index)"
        let foliage = SCNNode(geometry: SCNSphere(radius: 0.35))
        foliage.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.48, blue: 0.28, alpha: 1), roughness: 0.92)
        foliage.scale = SCNVector3(1.2, 0.9, 1.0); foliage.position.y = 0.35; foliage.castsShadow = true; root.addChildNode(foliage)
        for i in 0..<6 {
            let berry = SCNNode(geometry: SCNSphere(radius: 0.025))
            berry.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.15, blue: 0.45, alpha: 1), roughness: 0.7)
            let ang = Float(i) * 1.05
            berry.position = SCNVector3(cos(ang) * 0.28, 0.3 + Float(i % 3) * 0.08, sin(ang) * 0.22)
            root.addChildNode(berry)
        }
        return root
    }
    static func berryTrellis(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBerryTrellisGeo"
        for x: Float in [-0.5, 0.5] {
            let post = softCapsule(radius: 0.04, height: 1.4, material: material)
            post.position = SCNVector3(x, 0.7, 0); root.addChildNode(post)
        }
        for i in 0..<3 {
            let wire = softCapsule(radius: 0.01, height: 1.1, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3))
            wire.eulerAngles.z = .pi / 2; wire.position.y = Float(i) * 0.35 + 0.4; root.addChildNode(wire)
        }
        return root
    }
    static func berryBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBerryBasketGeo"
        let basket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.2))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.1; basket.castsShadow = true; root.addChildNode(basket)
        for i in 0..<5 {
            let b = SCNNode(geometry: SCNSphere(radius: 0.03))
            b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.12, blue: 0.4, alpha: 1), roughness: 0.7)
            b.position = SCNVector3(Float(i % 3) * 0.06 - 0.06, 0.22, Float(i / 3) * 0.06)
            root.addChildNode(b)
        }
        return root
    }
    static func berryNetting() -> SCNNode {
        let root = SCNNode(); root.name = "htBerryNetGeo"
        let net = SCNNode(geometry: SCNBox(width: 1.4, height: 0.9, length: 0.02, chamferRadius: 0.005))
        net.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.75, blue: 0.8, alpha: 0.35), roughness: 0.95)
        net.geometry?.firstMaterial?.isDoubleSided = true
        net.position.y = 0.6; root.addChildNode(net); return root
    }
    static func berryLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBerryLadderGeo"
        for side: Float in [-0.15, 0.15] {
            let rail = softCapsule(radius: 0.02, height: 1.5, material: material)
            rail.position = SCNVector3(side, 0.75, 0); root.addChildNode(rail)
        }
        for i in 0..<5 {
            let rung = SCNNode(geometry: SCNBox(width: 0.35, height: 0.025, length: 0.04, chamferRadius: 0.008))
            rung.geometry?.firstMaterial = material
            rung.position.y = Float(i) * 0.28 + 0.2; root.addChildNode(rung)
        }
        return root
    }
    static func berryPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBerryPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func berryBirdScare() -> SCNNode {
        let root = SCNNode(); root.name = "htBerryScareGeo"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.02))
        disc.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.75, blue: 0.8, alpha: 1), roughness: 0.3, metalness: 0.5)
        disc.eulerAngles.x = .pi / 2; root.addChildNode(disc); return root
    }
    static func berryMulchRing() -> SCNNode {
        let root = SCNNode(); root.name = "htBerryMulchGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.4, pipeRadius: 0.06))
        ring.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.38, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.97)
        ring.eulerAngles.x = .pi / 2; ring.position.y = 0.04; root.addChildNode(ring); return root
    }
    static func berrySign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBerrySignGeo"
        let post = softCapsule(radius: 0.03, height: 0.9, material: material)
        post.position.y = 0.45; root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.5, height: 0.25, length: 0.04, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material; board.position.y = 0.85; board.castsShadow = true; root.addChildNode(board)
        return root
    }
    static func berryCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBerryCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.35, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.15; crate.castsShadow = true; root.addChildNode(crate)
        return root
    }
    static func berryIrrigation() -> SCNNode {
        let root = SCNNode(); root.name = "htBerryIrrigGeo"
        let hose = softCapsule(radius: 0.02, height: 1.2, material: Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.4, alpha: 1), roughness: 0.85))
        hose.eulerAngles.z = .pi / 2; hose.position.y = 0.05; root.addChildNode(hose); return root
    }

    static func pumpkinVine(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpVine-\(index)"
        let vine = softCapsule(radius: 0.02, height: 0.9, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.9))
        vine.eulerAngles.z = .pi / 2; vine.position.y = 0.05; root.addChildNode(vine)
        for i in 0..<3 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.1))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.52, blue: 0.28, alpha: 1), roughness: 0.92)
            leaf.scale = SCNVector3(1.5, 0.3, 1.0)
            leaf.position = SCNVector3(Float(i) * 0.25 - 0.25, 0.08, Float(i % 2) * 0.1)
            root.addChildNode(leaf)
        }
        return root
    }
    static func pumpkinFruit(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpkin-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: CGFloat(0.22 + Double(index % 3) * 0.04)))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.15, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.9, 1.1); body.position.y = 0.18; body.castsShadow = true; root.addChildNode(body)
        let stem = softCapsule(radius: 0.02, height: 0.12, material: Materials3D.matte(UIColor(red: 0.35, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.9))
        stem.position.y = 0.38; root.addChildNode(stem)
        return root
    }
    static func pumpkinHayBale(material: SCNMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpHayGeo"
        let bale = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.45, chamferRadius: 0.04))
        bale.geometry?.firstMaterial = material; bale.position.y = 0.2; bale.castsShadow = true; root.addChildNode(bale)
        return root
    }
    static func pumpkinWagon(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpWagonGeo"
        let bed = SCNNode(geometry: SCNBox(width: 1.2, height: 0.25, length: 0.7, chamferRadius: 0.03))
        bed.geometry?.firstMaterial = material; bed.position.y = 0.35; bed.castsShadow = true; root.addChildNode(bed)
        for x: Float in [-0.4, 0.4] {
            let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.04))
            wheel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.25, blue: 0.27, alpha: 1), roughness: 0.9)
            wheel.eulerAngles.y = .pi / 2; wheel.position = SCNVector3(x, 0.18, 0.4); root.addChildNode(wheel)
        }
        return root
    }
    static func pumpkinScarecrowMini(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpScareGeo"
        let pole = softCapsule(radius: 0.03, height: 1.2, material: material)
        pole.position.y = 0.6; root.addChildNode(pole)
        let arms = softCapsule(radius: 0.025, height: 0.7, material: material)
        arms.eulerAngles.z = .pi / 2; arms.position.y = 0.95; root.addChildNode(arms)
        let head = SCNNode(geometry: SCNSphere(radius: 0.1))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.7, blue: 0.4, alpha: 1), roughness: 0.9)
        head.position.y = 1.25; root.addChildNode(head)
        return root
    }
    static func pumpkinLeafPile(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpLeaf-\(index)"
        let pile = SCNNode(geometry: SCNSphere(radius: 0.18))
        pile.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.45, blue: 0.2, alpha: 1), roughness: 0.95)
        pile.scale = SCNVector3(1.4, 0.35, 1.2); pile.position.y = 0.05; root.addChildNode(pile); return root
    }
    static func pumpkinGourd(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGourd-\(index)"
        let g = SCNNode(geometry: SCNCapsule(capRadius: 0.08, height: 0.25))
        g.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.85, green: 0.75, blue: 0.35, alpha: 1) : UIColor(red: 0.6, green: 0.7, blue: 0.35, alpha: 1), roughness: 0.85)
        g.position.y = 0.12; root.addChildNode(g); return root
    }
    static func pumpkinFence(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpFenceGeo"
        return picketRun(count: 6, spacing: 0.4, material: material)
    }
    static func pumpkinSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpSignGeo"
        let post = softCapsule(radius: 0.035, height: 1.0, material: material)
        post.position.y = 0.5; root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.35, length: 0.05, chamferRadius: 0.02))
        board.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.55, blue: 0.2, alpha: 1), roughness: 0.85)
        board.position.y = 0.95; board.castsShadow = true; root.addChildNode(board)
        return root
    }
    static func pumpkinCornStalk(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCorn-\(index)"
        let stalk = softCapsule(radius: 0.025, height: 1.4, material: Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9))
        stalk.position.y = 0.7; root.addChildNode(stalk)
        for i in 0..<3 {
            let leaf = taperedBlade(width: 0.08, height: 0.45, material: Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.28, alpha: 1), roughness: 0.9), curve: 0.15)
            leaf.eulerAngles.y = Float(i) * 2.1; leaf.position.y = 0.5 + Float(i) * 0.2; root.addChildNode(leaf)
        }
        return root
    }
    static func pumpkinCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPumpCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.4, chamferRadius: 0.025))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.18; crate.castsShadow = true; root.addChildNode(crate)
        return root
    }

    static func farmStandShell(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFarmStandShellGeo"
        let counter = SCNNode(geometry: SCNBox(width: 2.2, height: 0.9, length: 0.8, chamferRadius: 0.04))
        counter.geometry?.firstMaterial = material; counter.position.y = 0.45; counter.castsShadow = true; root.addChildNode(counter)
        let roof = SCNNode(geometry: SCNBox(width: 2.5, height: 0.08, length: 1.2, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.85)
        roof.position.y = 1.8; roof.castsShadow = true; root.addChildNode(roof)
        for x: Float in [-1.0, 1.0] {
            let post = softCapsule(radius: 0.05, height: 1.8, material: material)
            post.position = SCNVector3(x, 0.9, -0.3); root.addChildNode(post)
        }
        return root
    }
    static func farmStandAwning() -> SCNNode {
        let root = SCNNode(); root.name = "htFarmAwningGeo"
        let awning = SCNNode(geometry: SCNBox(width: 2.4, height: 0.06, length: 0.7, chamferRadius: 0.015))
        awning.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.55, alpha: 1), roughness: 0.9)
        awning.eulerAngles.x = -0.25; awning.castsShadow = true; root.addChildNode(awning)
        return root
    }
    static func farmProduceCrate(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htProduceCrate-\(index)"
        let crate = SCNNode(geometry: SCNBox(width: 0.4, height: 0.28, length: 0.35, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.14; crate.castsShadow = true; root.addChildNode(crate)
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.25, blue: 0.2, alpha: 1),
            UIColor(red: 0.95, green: 0.7, blue: 0.2, alpha: 1),
            UIColor(red: 0.4, green: 0.65, blue: 0.3, alpha: 1)
        ]
        for i in 0..<4 {
            let fruit = SCNNode(geometry: SCNSphere(radius: 0.05))
            fruit.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.75)
            fruit.position = SCNVector3(Float(i % 2) * 0.1 - 0.05, 0.3, Float(i / 2) * 0.1 - 0.05)
            root.addChildNode(fruit)
        }
        return root
    }
    static func farmStandScale() -> SCNNode {
        let root = SCNNode(); root.name = "htFarmScaleGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.08))
        base.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.35)
        base.position.y = 0.04; root.addChildNode(base)
        let post = softCapsule(radius: 0.015, height: 0.35, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35))
        post.position.y = 0.22; root.addChildNode(post)
        let pan = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.02))
        pan.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.6, green: 0.6, blue: 0.62, alpha: 1), roughness: 0.45, metalness: 0.4)
        pan.position.y = 0.4; root.addChildNode(pan)
        return root
    }
    static func farmPriceChalk(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFarmChalkGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.55, height: 0.4, length: 0.04, chamferRadius: 0.015))
        board.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.22, blue: 0.2, alpha: 1), roughness: 0.95)
        board.castsShadow = true; root.addChildNode(board)
        let frame = SCNNode(geometry: SCNBox(width: 0.6, height: 0.45, length: 0.03, chamferRadius: 0.01))
        frame.geometry?.firstMaterial = material; frame.position.z = -0.02; root.addChildNode(frame)
        return root
    }
    static func farmCashTin() -> SCNNode {
        let root = SCNNode(); root.name = "htFarmTinGeo"
        let tin = SCNNode(geometry: SCNBox(width: 0.2, height: 0.1, length: 0.15, chamferRadius: 0.015))
        tin.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.45, metalness: 0.35)
        tin.castsShadow = true; root.addChildNode(tin); return root
    }
    static func farmFlowerJar(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFarmJar-\(index)"
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.18))
        jar.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.8, blue: 0.85, alpha: 0.5), roughness: 0.2, metalness: 0.05)
        jar.position.y = 0.09; root.addChildNode(jar)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.9, green: 0.4, blue: 0.5, alpha: 1) : UIColor(red: 0.95, green: 0.85, blue: 0.3, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.22; root.addChildNode(bloom)
        return root
    }
    static func farmStool(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFarmStoolGeo"
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.06))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.45; seat.castsShadow = true; root.addChildNode(seat)
        for i in 0..<3 {
            let leg = softCapsule(radius: 0.02, height: 0.45, material: material)
            let ang = Float(i) * 2.1
            leg.position = SCNVector3(cos(ang) * 0.12, 0.22, sin(ang) * 0.12); root.addChildNode(leg)
        }
        return root
    }
    static func farmBasketStack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFarmBasketsGeo"
        for i in 0..<2 {
            let b = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.15))
            b.geometry?.firstMaterial = material
            b.position.y = Float(i) * 0.16 + 0.08; b.castsShadow = true; root.addChildNode(b)
        }
        return root
    }
    static func farmLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htFarmLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.14, height: 0.2, length: 0.14, chamferRadius: 0.02))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.15; body.castsShadow = true; root.addChildNode(body)
        let glow = SCNNode(geometry: SCNSphere(radius: 0.05))
        glow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1), roughness: 0.5)
        glow.position.y = 0.15; glow.castsShadow = false; root.addChildNode(glow)
        return root
    }
    static func farmPathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFarmPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.4, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }


    // MARK: - HT MountingBlock / TackTrunk / FeedBin / SaltBlock densify helpers

    static func mountingBlockSteps(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMountBlockGeo"
        for i in 0..<3 {
            let step = SCNNode(geometry: SCNBox(
                width: CGFloat(0.9 - Double(i) * 0.15),
                height: 0.22, length: CGFloat(0.55 - Double(i) * 0.05), chamferRadius: 0.03))
            step.geometry?.firstMaterial = material
            step.position = SCNVector3(0, Float(i) * 0.22 + 0.11, Float(i) * -0.08)
            step.castsShadow = true; step.name = "htMountStep-\(i)"; root.addChildNode(step)
        }
        return root
    }
    static func mountingBlockRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMountRailGeo"
        let rail = softCapsule(radius: 0.03, height: 0.85, material: material)
        rail.position.y = 0.55; rail.castsShadow = true; root.addChildNode(rail)
        let grip = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        grip.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3)
        grip.position.y = 0.95; root.addChildNode(grip)
        return root
    }
    static func mountingBlockPad(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMountPad-\(index)"
        let pad = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.25, chamferRadius: 0.015))
        pad.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.95)
        pad.position.y = 0.02; root.addChildNode(pad); return root
    }
    static func mountingBlockBootScraper() -> SCNNode {
        let root = SCNNode(); root.name = "htBootScraperGeo"
        let bar = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.06, chamferRadius: 0.01))
        bar.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35)
        bar.position.y = 0.08; root.addChildNode(bar)
        for x: Float in [-0.15, 0.15] {
            let leg = softCapsule(radius: 0.015, height: 0.12, material: Materials3D.wood())
            leg.position = SCNVector3(x, 0.04, 0); root.addChildNode(leg)
        }
        return root
    }
    static func mountingBlockLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htMountLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.12, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.12; body.castsShadow = true; root.addChildNode(body)
        let glow = SCNNode(geometry: SCNSphere(radius: 0.04))
        glow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1), roughness: 0.5)
        glow.position.y = 0.12; glow.castsShadow = false; root.addChildNode(glow)
        return root
    }
    static func mountingBlockHook(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMountHook-\(index)"
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        hook.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        hook.eulerAngles.x = .pi / 2; root.addChildNode(hook); return root
    }
    static func mountingBlockLeadRope() -> SCNNode {
        let root = SCNNode(); root.name = "htMountLeadGeo"
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
        coil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.92)
        coil.eulerAngles.x = .pi / 2; root.addChildNode(coil); return root
    }
    static func mountingBlockMat() -> SCNNode {
        let root = SCNNode(); root.name = "htMountMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.0, height: 0.03, length: 0.7, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.97)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func mountingBlockFlowerPot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMountPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.18))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.9)
        pot.position.y = 0.09; root.addChildNode(pot)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.45, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.2; root.addChildNode(bloom)
        return root
    }
    static func mountingBlockPathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMountPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func mountingBlockShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htMountShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.3), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }
    static func mountingBlockNamePlate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMountPlateGeo"
        let plate = SCNNode(geometry: SCNBox(width: 0.35, height: 0.12, length: 0.03, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = material; plate.castsShadow = true; root.addChildNode(plate)
        return root
    }

    static func tackTrunkBody(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTackTrunkGeo"
        let body = SCNNode(geometry: SCNBox(width: 1.1, height: 0.55, length: 0.6, chamferRadius: 0.04))
        body.geometry?.firstMaterial = material; body.position.y = 0.28; body.castsShadow = true; root.addChildNode(body)
        let lid = SCNNode(geometry: SCNBox(width: 1.14, height: 0.08, length: 0.64, chamferRadius: 0.02))
        lid.geometry?.firstMaterial = material; lid.position.y = 0.58; root.addChildNode(lid)
        return root
    }
    static func tackTrunkLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htTackLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.04, chamferRadius: 0.008))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(latch); return root
    }
    static func tackTrunkHandle(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTackHandle-\(index)"
        let h = softCapsule(radius: 0.02, height: 0.25, material: material)
        h.eulerAngles.z = .pi / 2; root.addChildNode(h); return root
    }
    static func tackBlanketRoll(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTackBlanket-\(index)"
        let roll = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.45))
        roll.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1) : UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1),
            roughness: 0.92)
        roll.eulerAngles.z = .pi / 2; roll.castsShadow = true; root.addChildNode(roll)
        return root
    }
    static func tackBridleHook(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTackBridle-\(index)"
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        hook.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        hook.eulerAngles.x = .pi / 2; root.addChildNode(hook)
        let strap = softCapsule(radius: 0.015, height: 0.35, material: Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9))
        strap.position.y = -0.2; root.addChildNode(strap)
        return root
    }
    static func tackBootPair(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTackBoot-\(index)"
        for x: Float in [-0.08, 0.08] {
            let boot = SCNNode(geometry: SCNBox(width: 0.1, height: 0.28, length: 0.22, chamferRadius: 0.02))
            boot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.22, blue: 0.18, alpha: 1), roughness: 0.88)
            boot.position = SCNVector3(x, 0.14, 0); boot.castsShadow = true; root.addChildNode(boot)
        }
        return root
    }
    static func tackHelmet() -> SCNNode {
        let root = SCNNode(); root.name = "htTackHelmetGeo"
        let helm = SCNNode(geometry: SCNSphere(radius: 0.12))
        helm.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.2, green: 0.22, blue: 0.25, alpha: 1), roughness: 0.4, metalness: 0.15)
        helm.scale = SCNVector3(1.1, 0.85, 1.15); helm.position.y = 0.1; helm.castsShadow = true; root.addChildNode(helm)
        return root
    }
    static func tackGroomingBox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTackGroomGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.4, height: 0.22, length: 0.28, chamferRadius: 0.025))
        box.geometry?.firstMaterial = material; box.position.y = 0.11; box.castsShadow = true; root.addChildNode(box)
        return root
    }
    static func tackSaddleSoap() -> SCNNode {
        let root = SCNNode(); root.name = "htTackSoapGeo"
        let tin = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.05))
        tin.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.3)
        tin.position.y = 0.025; root.addChildNode(tin); return root
    }
    static func tackNameTag(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTackTagGeo"
        let tag = SCNNode(geometry: SCNBox(width: 0.28, height: 0.1, length: 0.02, chamferRadius: 0.008))
        tag.geometry?.firstMaterial = material; root.addChildNode(tag); return root
    }
    static func tackRugFold(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTackRug-\(index)"
        let rug = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.35, chamferRadius: 0.02))
        rug.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.93)
        rug.position.y = 0.04; root.addChildNode(rug); return root
    }
    static func tackTrunkShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htTackShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.3, 1, 0.8); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func feedBinBody(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedBinGeo"
        let bin = SCNNode(geometry: SCNBox(width: 0.9, height: 1.0, length: 0.7, chamferRadius: 0.04))
        bin.geometry?.firstMaterial = material; bin.position.y = 0.5; bin.castsShadow = true; root.addChildNode(bin)
        let lid = SCNNode(geometry: SCNBox(width: 0.95, height: 0.06, length: 0.75, chamferRadius: 0.02))
        lid.geometry?.firstMaterial = material; lid.position.y = 1.03; root.addChildNode(lid)
        return root
    }
    static func feedBinScoop() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedScoopGeo"
        let scoop = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.28, chamferRadius: 0.02))
        scoop.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.3)
        scoop.position.y = 0.04; root.addChildNode(scoop)
        let handle = softCapsule(radius: 0.015, height: 0.25, material: Materials3D.wood())
        handle.eulerAngles.z = .pi / 2; handle.position = SCNVector3(-0.15, 0.04, 0); root.addChildNode(handle)
        return root
    }
    static func feedGrainSpill(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedSpill-\(index)"
        let pile = SCNNode(geometry: SCNSphere(radius: CGFloat(0.08 + Double(index % 2) * 0.03)))
        pile.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.4, alpha: 1), roughness: 0.95)
        pile.scale = SCNVector3(1.4, 0.35, 1.1); pile.position.y = 0.02; root.addChildNode(pile); return root
    }
    static func feedSack(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedSack-\(index)"
        let sack = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.25, chamferRadius: 0.04))
        sack.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.62, blue: 0.45, alpha: 1), roughness: 0.94)
        sack.position.y = 0.22; sack.castsShadow = true; root.addChildNode(sack)
        return root
    }
    static func feedBinLabel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedLabelGeo"
        let label = SCNNode(geometry: SCNBox(width: 0.35, height: 0.15, length: 0.03, chamferRadius: 0.01))
        label.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.9)
        root.addChildNode(label); return root
    }
    static func feedBucket(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedBucket-\(index)"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b)
        return root
    }
    static func feedBinHinge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedHinge-\(index)"
        let h = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.05, chamferRadius: 0.008))
        h.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(h); return root
    }
    static func feedMeasureCup() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedCupGeo"
        let cup = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.12))
        cup.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1), roughness: 0.85)
        cup.position.y = 0.06; root.addChildNode(cup); return root
    }
    static func feedBinPallet(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedPalletGeo"
        let pallet = SCNNode(geometry: SCNBox(width: 1.1, height: 0.1, length: 0.85, chamferRadius: 0.015))
        pallet.geometry?.firstMaterial = material; pallet.position.y = 0.05; pallet.castsShadow = true; root.addChildNode(pallet)
        return root
    }
    static func feedCatBowl() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedCatBowlGeo"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.05))
        bowl.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.7, blue: 0.72, alpha: 1), roughness: 0.7)
        bowl.position.y = 0.025; root.addChildNode(bowl); return root
    }
    static func feedBinBroom(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedBroomGeo"
        let handle = softCapsule(radius: 0.02, height: 1.1, material: material)
        handle.position.y = 0.55; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.3, height: 0.08, length: 0.1, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95)
        head.position.y = 0.05; root.addChildNode(head)
        return root
    }
    static func feedBinShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.3), roughness: 0.98)
        d.scale = SCNVector3(1.2, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func saltBlockCube(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltCube-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.95, green: 0.92, blue: 0.88, alpha: 1),
            UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1),
            UIColor(red: 0.7, green: 0.55, blue: 0.4, alpha: 1)
        ]
        let cube = SCNNode(geometry: SCNBox(width: 0.35, height: 0.35, length: 0.35, chamferRadius: 0.03))
        cube.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.85)
        cube.position.y = 0.18; cube.castsShadow = true; root.addChildNode(cube)
        return root
    }
    static func saltBlockHolder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltHolderGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.5, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = material; tray.position.y = 0.04; tray.castsShadow = true; root.addChildNode(tray)
        for x: Float in [-0.2, 0.2] {
            for z: Float in [-0.2, 0.2] {
                let peg = softCapsule(radius: 0.02, height: 0.25, material: material)
                peg.position = SCNVector3(x, 0.15, z); root.addChildNode(peg)
            }
        }
        return root
    }
    static func saltLickWear(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltWear-\(index)"
        let dent = SCNNode(geometry: SCNSphere(radius: 0.06))
        dent.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.88, blue: 0.82, alpha: 1), roughness: 0.8)
        dent.scale = SCNVector3(1.2, 0.4, 1.0); root.addChildNode(dent); return root
    }
    static func saltMineralBag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMineral-\(index)"
        let bag = SCNNode(geometry: SCNBox(width: 0.3, height: 0.4, length: 0.2, chamferRadius: 0.03))
        bag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.5, blue: 0.65, alpha: 1), roughness: 0.92)
        bag.position.y = 0.2; bag.castsShadow = true; root.addChildNode(bag)
        return root
    }
    static func saltBlockPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltPostGeo"
        let post = softCapsule(radius: 0.05, height: 0.9, material: material)
        post.position.y = 0.45; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func saltBlockChain() -> SCNNode {
        let root = SCNNode(); root.name = "htSaltChainGeo"
        for i in 0..<4 {
            let link = SCNNode(geometry: SCNTorus(ringRadius: 0.03, pipeRadius: 0.008))
            link.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
            link.position.y = Float(i) * -0.06; link.eulerAngles.y = Float(i) * 0.4; root.addChildNode(link)
        }
        return root
    }
    static func saltBlockStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltStandGeo"
        let top = SCNNode(geometry: SCNBox(width: 0.45, height: 0.06, length: 0.45, chamferRadius: 0.015))
        top.geometry?.firstMaterial = material; top.position.y = 0.55; top.castsShadow = true; root.addChildNode(top)
        for x: Float in [-0.15, 0.15] {
            let leg = softCapsule(radius: 0.025, height: 0.55, material: material)
            leg.position = SCNVector3(x, 0.27, 0); root.addChildNode(leg)
        }
        return root
    }
    static func saltCrumbTrail(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltCrumb-\(index)"
        let c = SCNNode(geometry: SCNSphere(radius: 0.03))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.92, green: 0.9, blue: 0.85, alpha: 1), roughness: 0.9)
        c.scale = SCNVector3(1.5, 0.3, 1.2); root.addChildNode(c); return root
    }
    static func saltWaterBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htSaltWaterGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.25))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.55, blue: 0.6, alpha: 1), roughness: 0.5, metalness: 0.25)
        b.position.y = 0.12; b.castsShadow = true; root.addChildNode(b)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.5), roughness: 0.2, metalness: 0.05)
        water.position.y = 0.2; root.addChildNode(water)
        return root
    }
    static func saltFenceRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltRailGeo"
        let rail = softRailBar(length: 1.2, radius: 0.03, material: material)
        rail.position.y = 0.5; root.addChildNode(rail); return root
    }
    static func saltBlockSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSaltSignGeo"
        let post = softCapsule(radius: 0.025, height: 0.7, material: material)
        post.position.y = 0.35; root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.4, height: 0.2, length: 0.03, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; board.position.y = 0.65; root.addChildNode(board)
        return root
    }
    static func saltBlockShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSaltShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }


    // MARK: - HT HitchRail / WaterTroughExpand / HayNet / BlanketRack densify helpers

    static func hitchRailPosts(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchPostsGeo"
        for x: Float in [-1.2, 1.2] {
            let post = softCapsule(radius: 0.07, height: 1.4, material: material)
            post.position = SCNVector3(x, 0.7, 0); post.castsShadow = true; root.addChildNode(post)
            let cap = SCNNode(geometry: SCNSphere(radius: 0.08))
            cap.geometry?.firstMaterial = material; cap.position = SCNVector3(x, 1.4, 0); root.addChildNode(cap)
        }
        return root
    }
    static func hitchRailBar(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchBarGeo"
        let bar = softRailBar(length: 2.5, radius: 0.045, material: material)
        bar.position.y = 1.05; bar.castsShadow = true; root.addChildNode(bar)
        return root
    }
    static func hitchRing(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchRing-\(index)"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.012))
        ring.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        ring.eulerAngles.x = .pi / 2; root.addChildNode(ring); return root
    }
    static func hitchLeadCoil(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchLead-\(index)"
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.09, pipeRadius: 0.02))
        coil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.92)
        coil.eulerAngles.x = .pi / 2; root.addChildNode(coil); return root
    }
    static func hitchRailBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHitchBaseGeo"
        for x: Float in [-1.2, 1.2] {
            let base = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.12))
            base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            base.position = SCNVector3(x, 0.06, 0); root.addChildNode(base)
        }
        return root
    }
    static func hitchBucket(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchBucket-\(index)"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func hitchManureFork(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchForkGeo"
        let handle = softCapsule(radius: 0.02, height: 1.2, material: material)
        handle.position.y = 0.6; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.28, height: 0.04, length: 0.08, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3)
        head.position.y = 1.2; root.addChildNode(head)
        return root
    }
    static func hitchMat() -> SCNNode {
        let root = SCNNode(); root.name = "htHitchMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.4, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func hitchCrossBrace(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchBraceGeo"
        let brace = SCNNode(geometry: SCNBox(width: 2.3, height: 0.05, length: 0.05, chamferRadius: 0.01))
        brace.geometry?.firstMaterial = material; brace.position.y = 0.45; root.addChildNode(brace)
        return root
    }
    static func hitchLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htHitchLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.12, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.12; body.castsShadow = true; root.addChildNode(body)
        let glow = SCNNode(geometry: SCNSphere(radius: 0.04))
        glow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 1), roughness: 0.5)
        glow.position.y = 0.12; glow.castsShadow = false; root.addChildNode(glow)
        return root
    }
    static func hitchPathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHitchPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func hitchRailShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHitchShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func troughExpandBasin() -> SCNNode {
        let root = SCNNode(); root.name = "htTroughBasinGeo"
        let basin = SCNNode(geometry: SCNBox(width: 2.0, height: 0.45, length: 0.7, chamferRadius: 0.05))
        basin.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.2)
        basin.position.y = 0.35; basin.castsShadow = true; root.addChildNode(basin)
        let water = SCNNode(geometry: SCNBox(width: 1.85, height: 0.08, length: 0.55, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.55), roughness: 0.15, metalness: 0.05)
        water.position.y = 0.48; water.castsShadow = false; root.addChildNode(water)
        return root
    }
    static func troughExpandLegs(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTroughLegsGeo"
        for x: Float in [-0.85, 0.85] {
            let leg = softCapsule(radius: 0.04, height: 0.35, material: material)
            leg.position = SCNVector3(x, 0.15, 0); root.addChildNode(leg)
        }
        return root
    }
    static func troughExpandFloat() -> SCNNode {
        let root = SCNNode(); root.name = "htTroughFloatGeo"
        let f = SCNNode(geometry: SCNSphere(radius: 0.06))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.7)
        f.position.y = 0.05; root.addChildNode(f); return root
    }
    static func troughExpandPipe() -> SCNNode {
        let root = SCNNode(); root.name = "htTroughPipeGeo"
        let pipe = softCapsule(radius: 0.03, height: 0.8, material: Materials3D.satin(UIColor(red: 0.5, green: 0.52, blue: 0.55, alpha: 1), roughness: 0.5, metalness: 0.35))
        pipe.position.y = 0.4; root.addChildNode(pipe)
        let spout = SCNNode(geometry: SCNBox(width: 0.25, height: 0.04, length: 0.04, chamferRadius: 0.008))
        spout.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.52, blue: 0.55, alpha: 1), roughness: 0.5, metalness: 0.35)
        spout.position = SCNVector3(0.15, 0.1, 0); root.addChildNode(spout)
        return root
    }
    static func troughExpandValve() -> SCNNode {
        let root = SCNNode(); root.name = "htTroughValveGeo"
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.012))
        wheel.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.45, metalness: 0.3)
        root.addChildNode(wheel); return root
    }
    static func troughExpandAlgae(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTroughAlgae-\(index)"
        let a = SCNNode(geometry: SCNSphere(radius: 0.05))
        a.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.95)
        a.scale = SCNVector3(1.5, 0.25, 0.8); root.addChildNode(a); return root
    }
    static func troughExpandDrain() -> SCNNode {
        let root = SCNNode(); root.name = "htTroughDrainGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.03))
        d.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(d); return root
    }
    static func troughExpandBrush(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTroughBrushGeo"
        let handle = softCapsule(radius: 0.015, height: 0.4, material: material)
        handle.position.y = 0.2; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.15, height: 0.05, length: 0.08, chamferRadius: 0.015))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95)
        head.position.y = 0.02; root.addChildNode(head)
        return root
    }
    static func troughExpandSplash(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTroughSplash-\(index)"
        let s = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.12 + Double(index % 2) * 0.05), height: 0.02))
        s.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.58, blue: 0.7, alpha: 0.35), roughness: 0.2, metalness: 0.05)
        s.castsShadow = false; root.addChildNode(s); return root
    }
    static func troughExpandLid(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTroughLidGeo"
        let lid = SCNNode(geometry: SCNBox(width: 0.6, height: 0.04, length: 0.5, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func troughExpandSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTroughSignGeo"
        let post = softCapsule(radius: 0.025, height: 0.7, material: material)
        post.position.y = 0.35; root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.35, height: 0.18, length: 0.03, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; board.position.y = 0.65; root.addChildNode(board)
        return root
    }
    static func troughExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htTroughShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 0.8); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func hayNetBag() -> SCNNode {
        let root = SCNNode(); root.name = "htHayNetBagGeo"
        let bag = SCNNode(geometry: SCNSphere(radius: 0.35))
        bag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.7, blue: 0.5, alpha: 1), roughness: 0.92)
        bag.scale = SCNVector3(1.0, 1.3, 0.9); bag.position.y = 0.45; bag.castsShadow = true; root.addChildNode(bag)
        return root
    }
    static func hayNetMesh() -> SCNNode {
        let root = SCNNode(); root.name = "htHayNetMeshGeo"
        let mesh = SCNNode(geometry: SCNSphere(radius: 0.38))
        mesh.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.55, blue: 0.5, alpha: 0.45), roughness: 0.9)
        mesh.geometry?.firstMaterial?.isDoubleSided = true
        mesh.scale = SCNVector3(1.0, 1.3, 0.9); mesh.position.y = 0.45; root.addChildNode(mesh)
        return root
    }
    static func hayNetRing() -> SCNNode {
        let root = SCNNode(); root.name = "htHayNetRingGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        ring.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(ring); return root
    }
    static func hayNetHook(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHayNetHookGeo"
        let post = softCapsule(radius: 0.04, height: 1.6, material: material)
        post.position.y = 0.8; post.castsShadow = true; root.addChildNode(post)
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        hook.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        hook.position.y = 1.5; hook.eulerAngles.x = .pi / 2; root.addChildNode(hook)
        return root
    }
    static func hayNetStrand(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHayStrand-\(index)"
        let s = softCapsule(radius: 0.008, height: 0.5, material: Materials3D.matte(UIColor(red: 0.7, green: 0.65, blue: 0.45, alpha: 1), roughness: 0.9))
        s.position.y = 0.25; root.addChildNode(s); return root
    }
    static func hayNetLooseFlake(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHayFlake-\(index)"
        let f = SCNNode(geometry: SCNBox(width: 0.15, height: 0.06, length: 0.12, chamferRadius: 0.02))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.78, green: 0.68, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(f); return root
    }
    static func hayNetSpare(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHaySpare-\(index)"
        let folded = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 0.3, chamferRadius: 0.02))
        folded.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.58, blue: 0.5, alpha: 1), roughness: 0.9)
        folded.position.y = 0.04; root.addChildNode(folded); return root
    }
    static func hayNetTag(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHayTagGeo"
        let tag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.1, length: 0.02, chamferRadius: 0.008))
        tag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.9)
        root.addChildNode(tag); return root
    }
    static func hayNetBaleBeside(material: SCNMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)) -> SCNNode {
        let root = SCNNode(); root.name = "htHayBaleBesideGeo"
        let bale = SCNNode(geometry: SCNBox(width: 0.7, height: 0.4, length: 0.45, chamferRadius: 0.04))
        bale.geometry?.firstMaterial = material; bale.position.y = 0.2; bale.castsShadow = true; root.addChildNode(bale)
        return root
    }
    static func hayNetPitchfork(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHayForkGeo"
        let handle = softCapsule(radius: 0.02, height: 1.3, material: material)
        handle.position.y = 0.65; root.addChildNode(handle)
        for i in 0..<4 {
            let tine = softCapsule(radius: 0.008, height: 0.25, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35))
            tine.position = SCNVector3(Float(i) * 0.05 - 0.075, 1.35, 0); root.addChildNode(tine)
        }
        return root
    }
    static func hayNetShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHayNetShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }
    static func hayNetPathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHayPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }

    static func blanketRackPosts(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketPostsGeo"
        for x: Float in [-0.6, 0.6] {
            let post = softCapsule(radius: 0.05, height: 1.5, material: material)
            post.position = SCNVector3(x, 0.75, 0); post.castsShadow = true; root.addChildNode(post)
        }
        return root
    }
    static func blanketRackRails(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketRailsGeo"
        for i in 0..<3 {
            let rail = softRailBar(length: 1.3, radius: 0.03, material: material)
            rail.position.y = Float(i) * 0.35 + 0.5; root.addChildNode(rail)
        }
        return root
    }
    static func blanketFold(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketFold-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1),
            UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1),
            UIColor(red: 0.55, green: 0.45, blue: 0.65, alpha: 1),
            UIColor(red: 0.85, green: 0.7, blue: 0.4, alpha: 1)
        ]
        let fold = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.45, chamferRadius: 0.02))
        fold.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.92)
        fold.castsShadow = true; root.addChildNode(fold); return root
    }
    static func blanketSaddlePad(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSaddlePad-\(index)"
        let pad = SCNNode(geometry: SCNBox(width: 0.55, height: 0.06, length: 0.4, chamferRadius: 0.025))
        pad.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.3, green: 0.35, blue: 0.45, alpha: 1) : UIColor(red: 0.5, green: 0.35, blue: 0.3, alpha: 1),
            roughness: 0.9)
        pad.castsShadow = true; root.addChildNode(pad); return root
    }
    static func blanketCoolerSheet() -> SCNNode {
        let root = SCNNode(); root.name = "htCoolerSheetGeo"
        let sheet = SCNNode(geometry: SCNBox(width: 1.1, height: 0.05, length: 0.7, chamferRadius: 0.02))
        sheet.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.82, blue: 0.75, alpha: 1), roughness: 0.9)
        sheet.castsShadow = true; root.addChildNode(sheet); return root
    }
    static func blanketClip(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketClip-\(index)"
        let clip = SCNNode(geometry: SCNBox(width: 0.06, height: 0.08, length: 0.03, chamferRadius: 0.008))
        clip.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(clip); return root
    }
    static func blanketBootTray(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketTrayGeo"
        let tray = SCNNode(geometry: SCNBox(width: 0.5, height: 0.08, length: 0.35, chamferRadius: 0.02))
        tray.geometry?.firstMaterial = material; tray.position.y = 0.04; root.addChildNode(tray)
        return root
    }
    static func blanketBrushHook() -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketBrushGeo"
        let brush = softCapsule(radius: 0.025, height: 0.3, material: Materials3D.wood())
        brush.position.y = 0.15; root.addChildNode(brush)
        let head = SCNNode(geometry: SCNBox(width: 0.1, height: 0.06, length: 0.08, chamferRadius: 0.015))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95)
        head.position.y = 0.02; root.addChildNode(head)
        return root
    }
    static func blanketNamePlate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketPlateGeo"
        let plate = SCNNode(geometry: SCNBox(width: 0.35, height: 0.12, length: 0.03, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = material; plate.castsShadow = true; root.addChildNode(plate)
        return root
    }
    static func blanketFloorMat() -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.03, length: 0.8, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func blanketRackShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func blanketSpareRoll(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBlanketRoll-\(index)"
        let roll = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 0.5))
        roll.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.92)
        roll.eulerAngles.z = .pi / 2; roll.castsShadow = true; root.addChildNode(roll)
        return root
    }


    // MARK: - HT GroomingBox / BootJack / HelmetPeg / LeadHook densify helpers

    static func groomingBoxBody(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGroomBoxGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.55, height: 0.3, length: 0.4, chamferRadius: 0.03))
        box.geometry?.firstMaterial = material; box.position.y = 0.15; box.castsShadow = true; root.addChildNode(box)
        let lid = SCNNode(geometry: SCNBox(width: 0.58, height: 0.05, length: 0.42, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; lid.position.y = 0.32; root.addChildNode(lid)
        return root
    }
    static func groomingBrush(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGroomBrush-\(index)"
        let handle = softCapsule(radius: 0.02, height: 0.22, material: Materials3D.wood())
        handle.position.y = 0.11; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.1, height: 0.05, length: 0.08, chamferRadius: 0.015))
        head.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1) : UIColor(red: 0.4, green: 0.4, blue: 0.45, alpha: 1),
            roughness: 0.95)
        head.position.y = 0.02; root.addChildNode(head)
        return root
    }
    static func groomingCurryComb() -> SCNNode {
        let root = SCNNode(); root.name = "htCurryCombGeo"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.04))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.85)
        disc.position.y = 0.02; root.addChildNode(disc)
        let strap = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.01))
        strap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9)
        strap.position.y = 0.06; root.addChildNode(strap)
        return root
    }
    static func groomingHoofPick() -> SCNNode {
        let root = SCNNode(); root.name = "htHoofPickGeo"
        let handle = softCapsule(radius: 0.015, height: 0.18, material: Materials3D.wood())
        handle.position.y = 0.09; root.addChildNode(handle)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.005, bottomRadius: 0.02, height: 0.08))
        tip.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        tip.position.y = 0.22; root.addChildNode(tip)
        return root
    }
    static func groomingManeComb() -> SCNNode {
        let root = SCNNode(); root.name = "htManeCombGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.18, height: 0.03, length: 0.05, chamferRadius: 0.008))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.25)
        root.addChildNode(body)
        for i in 0..<6 {
            let tooth = softCapsule(radius: 0.004, height: 0.06, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3))
            tooth.position = SCNVector3(Float(i) * 0.025 - 0.06, -0.04, 0); root.addChildNode(tooth)
        }
        return root
    }
    static func groomingSponge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGroomSponge-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.12, height: 0.05, length: 0.08, chamferRadius: 0.02))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.75, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func groomingSprayBottle() -> SCNNode {
        let root = SCNNode(); root.name = "htGroomSprayGeo"
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.18))
        bottle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.65, blue: 0.75, alpha: 0.7), roughness: 0.3, metalness: 0.05)
        bottle.position.y = 0.09; bottle.castsShadow = true; root.addChildNode(bottle)
        let nozzle = SCNNode(geometry: SCNBox(width: 0.06, height: 0.04, length: 0.04, chamferRadius: 0.008))
        nozzle.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.7, blue: 0.72, alpha: 1), roughness: 0.7)
        nozzle.position.y = 0.2; root.addChildNode(nozzle)
        return root
    }
    static func groomingTowel(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGroomTowel-\(index)"
        let t = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.2, chamferRadius: 0.015))
        t.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.9, green: 0.88, blue: 0.82, alpha: 1) : UIColor(red: 0.55, green: 0.65, blue: 0.75, alpha: 1),
            roughness: 0.93)
        root.addChildNode(t); return root
    }
    static func groomingScissors() -> SCNNode {
        let root = SCNNode(); root.name = "htGroomScissorsGeo"
        for ang: Float in [-0.2, 0.2] {
            let blade = SCNNode(geometry: SCNBox(width: 0.14, height: 0.015, length: 0.03, chamferRadius: 0.005))
            blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.6, green: 0.6, blue: 0.62, alpha: 1), roughness: 0.4, metalness: 0.45)
            blade.eulerAngles.z = ang; root.addChildNode(blade)
        }
        return root
    }
    static func groomingBoxLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htGroomLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.08, height: 0.05, length: 0.03, chamferRadius: 0.006))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(latch); return root
    }
    static func groomingBoxHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGroomHandleGeo"
        let h = softCapsule(radius: 0.018, height: 0.25, material: material)
        h.eulerAngles.z = .pi / 2; root.addChildNode(h); return root
    }
    static func groomingBoxShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htGroomShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.2, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func bootJackBase(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackBaseGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.45, chamferRadius: 0.02))
        base.geometry?.firstMaterial = material; base.position.y = 0.04; base.castsShadow = true; root.addChildNode(base)
        return root
    }
    static func bootJackVNotch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackVGeo"
        let left = SCNNode(geometry: SCNBox(width: 0.25, height: 0.12, length: 0.08, chamferRadius: 0.015))
        left.geometry?.firstMaterial = material; left.eulerAngles.z = 0.4; left.position = SCNVector3(-0.12, 0.12, 0.1); root.addChildNode(left)
        let right = SCNNode(geometry: SCNBox(width: 0.25, height: 0.12, length: 0.08, chamferRadius: 0.015))
        right.geometry?.firstMaterial = material; right.eulerAngles.z = -0.4; right.position = SCNVector3(0.12, 0.12, 0.1); root.addChildNode(right)
        return root
    }
    static func bootJackHeelPlate() -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackHeelGeo"
        let plate = SCNNode(geometry: SCNBox(width: 0.2, height: 0.03, length: 0.15, chamferRadius: 0.01))
        plate.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(plate); return root
    }
    static func bootJackStandingBoot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStandingBoot-\(index)"
        let boot = SCNNode(geometry: SCNBox(width: 0.12, height: 0.35, length: 0.25, chamferRadius: 0.025))
        boot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.2, blue: 0.16, alpha: 1), roughness: 0.88)
        boot.position.y = 0.18; boot.castsShadow = true; root.addChildNode(boot)
        return root
    }
    static func bootJackScraper() -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackScraperGeo"
        let bar = SCNNode(geometry: SCNBox(width: 0.35, height: 0.035, length: 0.05, chamferRadius: 0.008))
        bar.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35)
        bar.position.y = 0.06; root.addChildNode(bar)
        return root
    }
    static func bootJackMudMat() -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.03, length: 0.6, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.97)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func bootJackMudClump(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBootMud-\(index)"
        let m = SCNNode(geometry: SCNSphere(radius: 0.05))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.38, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.97)
        m.scale = SCNVector3(1.4, 0.3, 1.1); root.addChildNode(m); return root
    }
    static func bootJackSock(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBootSock-\(index)"
        let sock = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.18, chamferRadius: 0.015))
        sock.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.82, blue: 0.75, alpha: 1), roughness: 0.93)
        root.addChildNode(sock); return root
    }
    static func bootJackPeg(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackPegGeo"
        let peg = softCapsule(radius: 0.025, height: 0.9, material: material)
        peg.position.y = 0.45; root.addChildNode(peg)
        return root
    }
    static func bootJackSpur(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBootSpur-\(index)"
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        band.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(band)
        let rowel = SCNNode(geometry: SCNSphere(radius: 0.02))
        rowel.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4, metalness: 0.45)
        rowel.position.x = 0.05; root.addChildNode(rowel)
        return root
    }
    static func bootJackLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func bootJackShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htBootJackShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func helmetPegPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetPostGeo"
        let post = softCapsule(radius: 0.04, height: 1.4, material: material)
        post.position.y = 0.7; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func helmetPegArm(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetArm-\(index)"
        let arm = softCapsule(radius: 0.025, height: 0.35, material: material)
        arm.eulerAngles.z = .pi / 2; root.addChildNode(arm); return root
    }
    static func helmetOnPeg(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetOnPeg-\(index)"
        let helm = SCNNode(geometry: SCNSphere(radius: 0.12))
        helm.geometry?.firstMaterial = Materials3D.satin(
            index % 2 == 0 ? UIColor(red: 0.2, green: 0.22, blue: 0.25, alpha: 1) : UIColor(red: 0.35, green: 0.25, blue: 0.2, alpha: 1),
            roughness: 0.4, metalness: 0.15)
        helm.scale = SCNVector3(1.1, 0.85, 1.15); helm.castsShadow = true; root.addChildNode(helm)
        let visor = SCNNode(geometry: SCNBox(width: 0.18, height: 0.04, length: 0.08, chamferRadius: 0.01))
        visor.geometry?.firstMaterial = helm.geometry?.firstMaterial
        visor.position = SCNVector3(0, -0.05, 0.1); root.addChildNode(visor)
        return root
    }
    static func helmetPegBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetBaseGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.1))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.05; root.addChildNode(base); return root
    }
    static func helmetChinstrap(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htChinstrap-\(index)"
        let strap = softCapsule(radius: 0.01, height: 0.2, material: Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9))
        strap.eulerAngles.z = 0.5; root.addChildNode(strap); return root
    }
    static func helmetGlove(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetGlove-\(index)"
        let g = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.16, chamferRadius: 0.015))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.92)
        root.addChildNode(g); return root
    }
    static func helmetCrop(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetCropGeo"
        let crop = softCapsule(radius: 0.012, height: 0.7, material: material)
        crop.position.y = 0.35; root.addChildNode(crop)
        let flap = SCNNode(geometry: SCNBox(width: 0.06, height: 0.08, length: 0.02, chamferRadius: 0.005))
        flap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9)
        flap.position.y = 0.02; root.addChildNode(flap)
        return root
    }
    static func helmetNumberPinny(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPinny-\(index)"
        let pinny = SCNNode(geometry: SCNBox(width: 0.25, height: 0.3, length: 0.02, chamferRadius: 0.01))
        pinny.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.88, alpha: 1), roughness: 0.9)
        root.addChildNode(pinny); return root
    }
    static func helmetPegShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 0.3, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        return root
    }
    static func helmetHairNet() -> SCNNode {
        let root = SCNNode(); root.name = "htHairNetGeo"
        let net = SCNNode(geometry: SCNSphere(radius: 0.06))
        net.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.3, blue: 0.32, alpha: 0.5), roughness: 0.9)
        net.geometry?.firstMaterial?.isDoubleSided = true
        root.addChildNode(net); return root
    }
    static func helmetPegSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetSignGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.3, height: 0.12, length: 0.03, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; root.addChildNode(board); return root
    }
    static func helmetPegShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHelmetShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func leadHookPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLeadPostGeo"
        let post = softCapsule(radius: 0.05, height: 1.5, material: material)
        post.position.y = 0.75; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func leadHookRing(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLeadRing-\(index)"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.012))
        ring.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        ring.eulerAngles.x = .pi / 2; root.addChildNode(ring); return root
    }
    static func leadRopeCoil(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLeadCoil-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.65, green: 0.55, blue: 0.4, alpha: 1),
            UIColor(red: 0.4, green: 0.5, blue: 0.65, alpha: 1),
            UIColor(red: 0.55, green: 0.4, blue: 0.35, alpha: 1)
        ]
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
        coil.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.92)
        coil.eulerAngles.x = .pi / 2; root.addChildNode(coil)
        return root
    }
    static func leadHookClip(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLeadClip-\(index)"
        let clip = SCNNode(geometry: SCNBox(width: 0.04, height: 0.08, length: 0.03, chamferRadius: 0.008))
        clip.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(clip); return root
    }
    static func leadHookCrossbar(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLeadBarGeo"
        let bar = softRailBar(length: 1.2, radius: 0.03, material: material)
        bar.position.y = 1.2; root.addChildNode(bar); return root
    }
    static func leadHookBase() -> SCNNode {
        let root = SCNNode(); root.name = "htLeadBaseGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.1))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.05; root.addChildNode(base); return root
    }
    static func leadHookHalter(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHalter-\(index)"
        let nose = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        nose.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9)
        root.addChildNode(nose)
        let cheek = softCapsule(radius: 0.012, height: 0.25, material: Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9))
        cheek.position.y = 0.15; root.addChildNode(cheek)
        return root
    }
    static func leadHookNameTag(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLeadTag-\(index)"
        let tag = SCNNode(geometry: SCNBox(width: 0.18, height: 0.08, length: 0.02, chamferRadius: 0.006))
        tag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.9)
        root.addChildNode(tag); return root
    }
    static func leadHookBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htLeadBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.1; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func leadHookMat() -> SCNNode {
        let root = SCNNode(); root.name = "htLeadMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.0, height: 0.03, length: 0.6, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func leadHookLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htLeadLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func leadHookShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htLeadShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.4, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }


    // MARK: - HT StallNamePlate / GrainScoop / Pitchfork / WheelbarrowExpand densify helpers

    static func stallNamePlateBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallPlateGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.7, height: 0.28, length: 0.05, chamferRadius: 0.02))
        board.geometry?.firstMaterial = material; board.castsShadow = true; root.addChildNode(board)
        let trim = SCNNode(geometry: SCNBox(width: 0.75, height: 0.33, length: 0.03, chamferRadius: 0.01))
        trim.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.5, metalness: 0.25)
        trim.position.z = -0.02; root.addChildNode(trim)
        return root
    }
    static func stallNamePlateBracket(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallBracket-\(index)"
        let bracket = SCNNode(geometry: SCNBox(width: 0.06, height: 0.12, length: 0.08, chamferRadius: 0.01))
        bracket.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(bracket); return root
    }
    static func stallNameStar(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallStar-\(index)"
        let star = SCNNode(geometry: SCNSphere(radius: 0.04))
        star.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.85, green: 0.7, blue: 0.3, alpha: 1), roughness: 0.35, metalness: 0.4)
        root.addChildNode(star); return root
    }
    static func stallRibbon(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallRibbon-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.75, blue: 0.3, alpha: 1),
            UIColor(red: 0.7, green: 0.7, blue: 0.75, alpha: 1),
            UIColor(red: 0.7, green: 0.45, blue: 0.3, alpha: 1)
        ]
        let ribbon = SCNNode(geometry: SCNBox(width: 0.08, height: 0.25, length: 0.02, chamferRadius: 0.005))
        ribbon.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.9)
        root.addChildNode(ribbon); return root
    }
    static func stallHookPeg(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallPegGeo"
        let peg = softCapsule(radius: 0.02, height: 0.15, material: material)
        peg.eulerAngles.z = .pi / 2; root.addChildNode(peg); return root
    }
    static func stallHalterHang(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallHalter-\(index)"
        let nose = SCNNode(geometry: SCNTorus(ringRadius: 0.07, pipeRadius: 0.012))
        nose.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.9)
        root.addChildNode(nose); return root
    }
    static func stallDoorNumber(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallNum-\(index)"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.03))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.85)
        disc.eulerAngles.x = .pi / 2; root.addChildNode(disc); return root
    }
    static func stallWreathMini() -> SCNNode {
        let root = SCNNode(); root.name = "htStallWreathGeo"
        let w = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.03))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(w); return root
    }
    static func stallNameShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 0.5, height: 0.04, length: 0.2, chamferRadius: 0.01))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        return root
    }
    static func stallTrophyMini(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallTrophy-\(index)"
        let cup = SCNNode(geometry: SCNCone(topRadius: 0.04, bottomRadius: 0.06, height: 0.12))
        cup.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.8, green: 0.65, blue: 0.25, alpha: 1), roughness: 0.4, metalness: 0.45)
        cup.position.y = 0.06; root.addChildNode(cup)
        return root
    }
    static func stallPhotoFrame(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallFrameGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.03, chamferRadius: 0.01))
        frame.geometry?.firstMaterial = material; root.addChildNode(frame)
        let photo = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.01, chamferRadius: 0.005))
        photo.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.7, blue: 0.55, alpha: 1), roughness: 0.9)
        photo.position.z = 0.02; root.addChildNode(photo)
        return root
    }
    static func stallNameShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htStallShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.25), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.6); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func grainScoopBody() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainScoopGeo"
        let scoop = SCNNode(geometry: SCNBox(width: 0.28, height: 0.1, length: 0.35, chamferRadius: 0.025))
        scoop.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.3)
        scoop.position.y = 0.05; scoop.castsShadow = true; root.addChildNode(scoop)
        return root
    }
    static func grainScoopHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainHandleGeo"
        let h = softCapsule(radius: 0.02, height: 0.35, material: material)
        h.eulerAngles.z = .pi / 2; h.position.x = -0.25; root.addChildNode(h); return root
    }
    static func grainPile(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainPile-\(index)"
        let pile = SCNNode(geometry: SCNSphere(radius: CGFloat(0.1 + Double(index % 2) * 0.04)))
        pile.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.78, green: 0.68, blue: 0.4, alpha: 1), roughness: 0.95)
        pile.scale = SCNVector3(1.3, 0.4, 1.1); pile.position.y = 0.03; root.addChildNode(pile); return root
    }
    static func grainMeasureCan() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainCanGeo"
        let can = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.2))
        can.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.6, green: 0.6, blue: 0.62, alpha: 1), roughness: 0.5, metalness: 0.3)
        can.position.y = 0.1; can.castsShadow = true; root.addChildNode(can)
        return root
    }
    static func grainFunnel() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainFunnelGeo"
        let funnel = SCNNode(geometry: SCNCone(topRadius: 0.03, bottomRadius: 0.12, height: 0.2))
        funnel.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.52, blue: 0.55, alpha: 1), roughness: 0.5, metalness: 0.3)
        funnel.position.y = 0.1; root.addChildNode(funnel); return root
    }
    static func grainSackOpen(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainSack-\(index)"
        let sack = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.3, chamferRadius: 0.04))
        sack.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.62, blue: 0.45, alpha: 1), roughness: 0.94)
        sack.position.y = 0.25; sack.castsShadow = true; root.addChildNode(sack)
        return root
    }
    static func grainSpillTrail(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainSpill-\(index)"
        let s = SCNNode(geometry: SCNSphere(radius: 0.04))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.4, alpha: 1), roughness: 0.95)
        s.scale = SCNVector3(1.5, 0.25, 1.0); root.addChildNode(s); return root
    }
    static func grainScoopRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainRackGeo"
        let rack = SCNNode(geometry: SCNBox(width: 0.5, height: 0.06, length: 0.25, chamferRadius: 0.015))
        rack.geometry?.firstMaterial = material; rack.castsShadow = true; root.addChildNode(rack)
        return root
    }
    static func grainLabelTag(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainTagGeo"
        let tag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.1, length: 0.02, chamferRadius: 0.006))
        tag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.9)
        root.addChildNode(tag); return root
    }
    static func grainLidCover(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainLidGeo"
        let lid = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; root.addChildNode(lid); return root
    }
    static func grainMouseGuard() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainGuardGeo"
        let mesh = SCNNode(geometry: SCNBox(width: 0.4, height: 0.3, length: 0.02, chamferRadius: 0.005))
        mesh.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 0.6), roughness: 0.5, metalness: 0.3)
        mesh.geometry?.firstMaterial?.isDoubleSided = true
        root.addChildNode(mesh); return root
    }
    static func grainScoopShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func pitchforkHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchHandleGeo"
        let handle = softCapsule(radius: 0.025, height: 1.4, material: material)
        handle.position.y = 0.7; handle.castsShadow = true; root.addChildNode(handle)
        return root
    }
    static func pitchforkTines() -> SCNNode {
        let root = SCNNode(); root.name = "htPitchTinesGeo"
        let head = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.08, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(head)
        for i in 0..<4 {
            let tine = softCapsule(radius: 0.008, height: 0.3, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
            tine.position = SCNVector3(Float(i) * 0.08 - 0.12, 0.18, 0); root.addChildNode(tine)
        }
        return root
    }
    static func pitchforkLean(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchLeanGeo"
        let handle = softCapsule(radius: 0.022, height: 1.3, material: material)
        handle.position.y = 0.65; handle.eulerAngles.z = 0.35; root.addChildNode(handle)
        return root
    }
    static func pitchforkHayClump(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchHay-\(index)"
        let hay = SCNNode(geometry: SCNBox(width: 0.2, height: 0.1, length: 0.15, chamferRadius: 0.03))
        hay.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(hay); return root
    }
    static func pitchforkRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchRackGeo"
        for x: Float in [-0.3, 0.3] {
            let post = softCapsule(radius: 0.03, height: 1.2, material: material)
            post.position = SCNVector3(x, 0.6, 0); root.addChildNode(post)
        }
        let rail = softRailBar(length: 0.7, radius: 0.025, material: material)
        rail.position.y = 1.0; root.addChildNode(rail)
        return root
    }
    static func pitchforkShovel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchShovelGeo"
        let handle = softCapsule(radius: 0.02, height: 1.1, material: material)
        handle.position.y = 0.55; root.addChildNode(handle)
        let blade = SCNNode(geometry: SCNBox(width: 0.25, height: 0.02, length: 0.3, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35)
        blade.position.y = 0.05; root.addChildNode(blade)
        return root
    }
    static func pitchforkRake(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchRakeGeo"
        let handle = softCapsule(radius: 0.02, height: 1.2, material: material)
        handle.position.y = 0.6; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.4, height: 0.03, length: 0.08, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3)
        head.position.y = 1.2; root.addChildNode(head)
        return root
    }
    static func pitchforkGlove(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPitchGlove-\(index)"
        let g = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.16, chamferRadius: 0.015))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.92)
        root.addChildNode(g); return root
    }
    static func pitchforkManurePile() -> SCNNode {
        let root = SCNNode(); root.name = "htPitchManureGeo"
        let pile = SCNNode(geometry: SCNSphere(radius: 0.2))
        pile.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.97)
        pile.scale = SCNVector3(1.4, 0.5, 1.2); pile.position.y = 0.08; root.addChildNode(pile)
        return root
    }
    static func pitchforkBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htPitchBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func pitchforkMat() -> SCNNode {
        let root = SCNNode(); root.name = "htPitchMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 0.7, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func pitchforkShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPitchShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func wheelExpandBasin(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpBasinGeo"
        let basin = SCNNode(geometry: SCNBox(width: 1.2, height: 0.4, length: 0.6, chamferRadius: 0.04))
        basin.geometry?.firstMaterial = material; basin.position.y = 0.4; basin.castsShadow = true; root.addChildNode(basin)
        return root
    }
    static func wheelExpandTire() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpTireGeo"
        let tire = SCNNode(geometry: SCNTorus(ringRadius: 0.25, pipeRadius: 0.055))
        tire.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.18, green: 0.18, blue: 0.2, alpha: 1), roughness: 0.9)
        tire.eulerAngles.y = .pi / 2; tire.castsShadow = true; root.addChildNode(tire)
        let hub = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.1))
        hub.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35)
        hub.eulerAngles.z = .pi / 2; root.addChildNode(hub)
        return root
    }
    static func wheelExpandHandles(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpHandlesGeo"
        for z: Float in [-0.22, 0.22] {
            let h = softCapsule(radius: 0.03, height: 1.1, material: material)
            h.eulerAngles.z = .pi / 2; h.position = SCNVector3(-0.75, 0.45, z); root.addChildNode(h)
        }
        return root
    }
    static func wheelExpandLoadHay(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpHay-\(index)"
        let hay = SCNNode(geometry: SCNBox(width: 0.35, height: 0.2, length: 0.25, chamferRadius: 0.03))
        hay.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        hay.castsShadow = true; root.addChildNode(hay); return root
    }
    static func wheelExpandLoadDirt(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpDirt-\(index)"
        let dirt = SCNNode(geometry: SCNSphere(radius: 0.12))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.95)
        dirt.scale = SCNVector3(1.3, 0.55, 1.0); root.addChildNode(dirt); return root
    }
    static func wheelExpandStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpStandGeo"
        for z: Float in [-0.2, 0.2] {
            let leg = softCapsule(radius: 0.025, height: 0.4, material: material)
            leg.position = SCNVector3(-0.4, 0.18, z); root.addChildNode(leg)
        }
        return root
    }
    static func wheelExpandToolRake(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpRakeGeo"
        let handle = softCapsule(radius: 0.02, height: 1.15, material: material)
        handle.position.y = 0.55; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.08, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.3)
        head.position.y = 1.15; root.addChildNode(head)
        return root
    }
    static func wheelExpandBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.13, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func wheelExpandMud(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpMud-\(index)"
        let m = SCNNode(geometry: SCNSphere(radius: 0.07))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.38, green: 0.3, blue: 0.22, alpha: 1), roughness: 0.97)
        m.scale = SCNVector3(1.5, 0.25, 1.0); root.addChildNode(m); return root
    }
    static func wheelExpandGlove(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpGlove-\(index)"
        let g = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.15, chamferRadius: 0.015))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.92)
        root.addChildNode(g); return root
    }
    static func wheelExpandSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpSignGeo"
        let post = softCapsule(radius: 0.02, height: 0.6, material: material)
        post.position.y = 0.3; root.addChildNode(post)
        let board = SCNNode(geometry: SCNBox(width: 0.3, height: 0.15, length: 0.03, chamferRadius: 0.01))
        board.geometry?.firstMaterial = material; board.position.y = 0.55; root.addChildNode(board)
        return root
    }
    static func wheelExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelExpShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }


    // MARK: - HT StallDoor / CrossTies / WashBucket / SweatScraper densify helpers

    static func stallDoorPanel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallDoorGeo"
        let panel = SCNNode(geometry: SCNBox(width: 1.2, height: 1.8, length: 0.08, chamferRadius: 0.02))
        panel.geometry?.firstMaterial = material; panel.position.y = 0.9; panel.castsShadow = true; root.addChildNode(panel)
        let grate = SCNNode(geometry: SCNBox(width: 1.0, height: 0.5, length: 0.04, chamferRadius: 0.01))
        grate.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.3)
        grate.position.y = 1.5; root.addChildNode(grate)
        return root
    }
    static func stallDoorHinge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallHinge-\(index)"
        let h = SCNNode(geometry: SCNBox(width: 0.08, height: 0.12, length: 0.05, chamferRadius: 0.01))
        h.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(h); return root
    }
    static func stallDoorLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htStallLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.2, height: 0.06, length: 0.05, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(latch); return root
    }
    static func stallDoorSlideRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallRailGeo"
        let rail = softRailBar(length: 1.4, radius: 0.03, material: material)
        rail.position.y = 1.7; root.addChildNode(rail); return root
    }
    static func stallDoorKickBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallKickGeo"
        let kick = SCNNode(geometry: SCNBox(width: 1.15, height: 0.35, length: 0.06, chamferRadius: 0.015))
        kick.geometry?.firstMaterial = material; kick.position.y = 0.18; kick.castsShadow = true; root.addChildNode(kick)
        return root
    }
    static func stallDoorWindowBar(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallBar-\(index)"
        let bar = softCapsule(radius: 0.015, height: 0.45, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35))
        root.addChildNode(bar); return root
    }
    static func stallDoorThreshold() -> SCNNode {
        let root = SCNNode(); root.name = "htStallThreshGeo"
        let stone = SCNNode(geometry: SCNBox(width: 1.3, height: 0.08, length: 0.4, chamferRadius: 0.02))
        stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        stone.position.y = 0.04; root.addChildNode(stone); return root
    }
    static func stallDoorWheel(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallWheel-\(index)"
        let w = SCNNode(geometry: SCNTorus(ringRadius: 0.05, pipeRadius: 0.015))
        w.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.35)
        w.eulerAngles.y = .pi / 2; root.addChildNode(w); return root
    }
    static func stallDoorSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStallDoorSignGeo"
        let sign = SCNNode(geometry: SCNBox(width: 0.3, height: 0.15, length: 0.03, chamferRadius: 0.01))
        sign.geometry?.firstMaterial = material; root.addChildNode(sign); return root
    }
    static func stallDoorFeedSlot() -> SCNNode {
        let root = SCNNode(); root.name = "htStallFeedSlotGeo"
        let slot = SCNNode(geometry: SCNBox(width: 0.35, height: 0.2, length: 0.05, chamferRadius: 0.015))
        slot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.32, blue: 0.28, alpha: 1), roughness: 0.9)
        root.addChildNode(slot); return root
    }
    static func stallDoorStraw(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStallStraw-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.15, height: 0.04, length: 0.1, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.78, green: 0.68, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func stallDoorShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htStallDoorShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.7); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func crossTiePost(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossPost-\(index)"
        let post = softCapsule(radius: 0.06, height: 2.0, material: material)
        post.position.y = 1.0; post.castsShadow = true; root.addChildNode(post)
        let base = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.1))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.05; root.addChildNode(base)
        return root
    }
    static func crossTieRope(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossRope-\(index)"
        let rope = softCapsule(radius: 0.02, height: 1.8, material: Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.92))
        rope.eulerAngles.z = .pi / 2; rope.position.y = 1.4; root.addChildNode(rope)
        return root
    }
    static func crossTieRing(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossRing-\(index)"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.06, pipeRadius: 0.012))
        ring.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        ring.eulerAngles.x = .pi / 2; root.addChildNode(ring); return root
    }
    static func crossTiePanicSnap(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPanicSnap-\(index)"
        let snap = SCNNode(geometry: SCNBox(width: 0.05, height: 0.08, length: 0.03, chamferRadius: 0.008))
        snap.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(snap); return root
    }
    static func crossTieMat() -> SCNNode {
        let root = SCNNode(); root.name = "htCrossMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.2, height: 0.04, length: 1.2, chamferRadius: 0.015))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.02; root.addChildNode(mat); return root
    }
    static func crossTieBucket(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossBucket-\(index)"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func crossTieGroomBox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossGroomGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.3, chamferRadius: 0.025))
        box.geometry?.firstMaterial = material; box.position.y = 0.12; box.castsShadow = true; root.addChildNode(box)
        return root
    }
    static func crossTieHook(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossHook-\(index)"
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        hook.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        hook.eulerAngles.x = .pi / 2; root.addChildNode(hook); return root
    }
    static func crossTieLead(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossLead-\(index)"
        let coil = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.02))
        coil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.92)
        coil.eulerAngles.x = .pi / 2; root.addChildNode(coil); return root
    }
    static func crossTieLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htCrossLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func crossTiePathStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCrossPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func crossTieShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCrossShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func washBucketBody(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWashBucket-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1),
            UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 1),
            UIColor(red: 0.7, green: 0.45, blue: 0.35, alpha: 1)
        ]
        let b = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.3))
        b.geometry?.firstMaterial = Materials3D.satin(colors[index % colors.count], roughness: 0.55, metalness: 0.2)
        b.position.y = 0.15; b.castsShadow = true; root.addChildNode(b)
        let water = SCNNode(geometry: SCNCylinder(radius: 0.16, height: 0.05))
        water.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.5), roughness: 0.2, metalness: 0.05)
        water.position.y = 0.22; root.addChildNode(water)
        return root
    }
    static func washBucketHandle(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWashHandle-\(index)"
        let h = SCNNode(geometry: SCNTorus(ringRadius: 0.16, pipeRadius: 0.012))
        h.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35)
        h.eulerAngles.x = .pi / 2; h.position.y = 0.25; root.addChildNode(h); return root
    }
    static func washSponge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWashSponge-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.12, height: 0.05, length: 0.08, chamferRadius: 0.02))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.75, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func washSoapBottle() -> SCNNode {
        let root = SCNNode(); root.name = "htWashSoapGeo"
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.2))
        bottle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.7, blue: 0.85, alpha: 0.7), roughness: 0.3, metalness: 0.05)
        bottle.position.y = 0.1; bottle.castsShadow = true; root.addChildNode(bottle)
        return root
    }
    static func washHose() -> SCNNode {
        let root = SCNNode(); root.name = "htWashHoseGeo"
        let hose = softCapsule(radius: 0.025, height: 1.5, material: Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.4, alpha: 1), roughness: 0.85))
        hose.eulerAngles.z = .pi / 2; hose.position.y = 0.05; root.addChildNode(hose)
        return root
    }
    static func washNozzle() -> SCNNode {
        let root = SCNNode(); root.name = "htWashNozzleGeo"
        let n = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.06, chamferRadius: 0.015))
        n.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(n); return root
    }
    static func washDrainGrate() -> SCNNode {
        let root = SCNNode(); root.name = "htWashDrainGeo"
        let grate = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.03))
        grate.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.4)
        root.addChildNode(grate); return root
    }
    static func washPuddle(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWashPuddle-\(index)"
        let p = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.15 + Double(index % 2) * 0.08), height: 0.02))
        p.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.58, blue: 0.7, alpha: 0.4), roughness: 0.2, metalness: 0.05)
        p.castsShadow = false; root.addChildNode(p); return root
    }
    static func washTowel(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWashTowel-\(index)"
        let t = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.2, chamferRadius: 0.015))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.88, blue: 0.82, alpha: 1), roughness: 0.93)
        root.addChildNode(t); return root
    }
    static func washBrush(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWashBrush-\(index)"
        let handle = softCapsule(radius: 0.015, height: 0.2, material: Materials3D.wood())
        handle.position.y = 0.1; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.08, height: 0.04, length: 0.06, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95)
        head.position.y = 0.02; root.addChildNode(head)
        return root
    }
    static func washMat() -> SCNNode {
        let root = SCNNode(); root.name = "htWashMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.38, alpha: 1), roughness: 0.95)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func washBucketShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWashShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func sweatScraperBlade() -> SCNNode {
        let root = SCNNode(); root.name = "htSweatBladeGeo"
        let blade = SCNNode(geometry: SCNBox(width: 0.35, height: 0.02, length: 0.08, chamferRadius: 0.008))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4, metalness: 0.4)
        blade.castsShadow = true; root.addChildNode(blade)
        return root
    }
    static func sweatScraperHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSweatHandleGeo"
        let h = softCapsule(radius: 0.018, height: 0.25, material: material)
        h.eulerAngles.z = .pi / 2; h.position.x = -0.2; root.addChildNode(h); return root
    }
    static func sweatScraperHook() -> SCNNode {
        let root = SCNNode(); root.name = "htSweatHookGeo"
        let hook = SCNNode(geometry: SCNTorus(ringRadius: 0.04, pipeRadius: 0.01))
        hook.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        hook.eulerAngles.x = .pi / 2; root.addChildNode(hook); return root
    }
    static func sweatScraperRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSweatRackGeo"
        let rack = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 0.2, chamferRadius: 0.015))
        rack.geometry?.firstMaterial = material; rack.castsShadow = true; root.addChildNode(rack)
        return root
    }
    static func sweatDrip(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSweatDrip-\(index)"
        let d = SCNNode(geometry: SCNSphere(radius: 0.02))
        d.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.6, blue: 0.7, alpha: 0.5), roughness: 0.2, metalness: 0.05)
        d.castsShadow = false; root.addChildNode(d); return root
    }
    static func sweatTowel(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSweatTowel-\(index)"
        let t = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.25, chamferRadius: 0.015))
        t.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.9, green: 0.88, blue: 0.82, alpha: 1) : UIColor(red: 0.55, green: 0.65, blue: 0.75, alpha: 1),
            roughness: 0.93)
        root.addChildNode(t); return root
    }
    static func sweatSheddingBlade() -> SCNNode {
        let root = SCNNode(); root.name = "htSheddingBladeGeo"
        let blade = SCNNode(geometry: SCNBox(width: 0.3, height: 0.025, length: 0.1, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(blade)
        let handle = softCapsule(radius: 0.015, height: 0.2, material: Materials3D.wood())
        handle.eulerAngles.z = .pi / 2; handle.position.x = -0.2; root.addChildNode(handle)
        return root
    }
    static func sweatCurry() -> SCNNode {
        let root = SCNNode(); root.name = "htSweatCurryGeo"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.035))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.85)
        disc.position.y = 0.02; root.addChildNode(disc)
        return root
    }
    static func sweatSpray() -> SCNNode {
        let root = SCNNode(); root.name = "htSweatSprayGeo"
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 0.18))
        bottle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.7, blue: 0.5, alpha: 0.7), roughness: 0.3, metalness: 0.05)
        bottle.position.y = 0.09; bottle.castsShadow = true; root.addChildNode(bottle)
        return root
    }
    static func sweatPeg(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSweatPegGeo"
        let peg = softCapsule(radius: 0.02, height: 0.9, material: material)
        peg.position.y = 0.45; root.addChildNode(peg); return root
    }
    static func sweatMat() -> SCNNode {
        let root = SCNNode(); root.name = "htSweatMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 0.8, height: 0.03, length: 0.5, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func sweatScraperShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSweatShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }


    // MARK: - HT ArenaGate / JumpStandard / BarrelPad / DressageLetter densify helpers

    static func arenaGatePosts(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaGatePostsGeo"
        for x: Float in [-1.0, 1.0] {
            let post = softCapsule(radius: 0.08, height: 1.8, material: material)
            post.position = SCNVector3(x, 0.9, 0); post.castsShadow = true; root.addChildNode(post)
        }
        return root
    }
    static func arenaGateBar(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaGateBarGeo"
        let bar = softRailBar(length: 2.1, radius: 0.04, material: material)
        bar.position.y = 1.0; bar.castsShadow = true; root.addChildNode(bar)
        return root
    }
    static func arenaGateLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htArenaGateLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.18, height: 0.06, length: 0.05, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(latch); return root
    }
    static func arenaGateHinge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaHinge-\(index)"
        let h = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 0.05, chamferRadius: 0.01))
        h.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        root.addChildNode(h); return root
    }
    static func arenaGateSign(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaGateSignGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.5, height: 0.25, length: 0.04, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material; board.castsShadow = true; root.addChildNode(board)
        return root
    }
    static func arenaGateFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaFlower-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.9)
        pot.position.y = 0.1; root.addChildNode(pot)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.08))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.45, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.28; root.addChildNode(bloom)
        return root
    }
    static func arenaGateCone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaCone-\(index)"
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.4))
        cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.15, alpha: 1), roughness: 0.85)
        cone.position.y = 0.2; cone.castsShadow = true; root.addChildNode(cone)
        return root
    }
    static func arenaGatePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.45, height: 0.04, length: 0.4, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func arenaGateChain() -> SCNNode {
        let root = SCNNode(); root.name = "htArenaChainGeo"
        for i in 0..<5 {
            let link = SCNNode(geometry: SCNTorus(ringRadius: 0.03, pipeRadius: 0.008))
            link.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
            link.position.x = Float(i) * 0.06 - 0.12; link.eulerAngles.y = Float(i) * 0.4; root.addChildNode(link)
        }
        return root
    }
    static func arenaGateFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArenaFlag-\(index)"
        let pole = softCapsule(radius: 0.015, height: 0.8, material: Materials3D.wood())
        pole.position.y = 0.4; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.25, height: 0.15, length: 0.02, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.25, green: 0.45, blue: 0.75, alpha: 1) : UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1),
            roughness: 0.9)
        flag.position = SCNVector3(0.12, 0.7, 0); root.addChildNode(flag)
        return root
    }
    static func arenaGateMat() -> SCNNode {
        let root = SCNNode(); root.name = "htArenaGateMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.2, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.95)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func arenaGateShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htArenaGateShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func jumpStandardPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpPostGeo"
        let post = softCapsule(radius: 0.06, height: 1.6, material: material)
        post.position.y = 0.8; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func jumpStandardCup(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpCup-\(index)"
        let cup = SCNNode(geometry: SCNBox(width: 0.1, height: 0.06, length: 0.12, chamferRadius: 0.015))
        cup.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.3)
        root.addChildNode(cup); return root
    }
    static func jumpStandardRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpRailGeo"
        let rail = softCapsule(radius: 0.05, height: 3.0, material: material)
        rail.eulerAngles.z = .pi / 2; rail.position.y = 0.8; rail.castsShadow = true; root.addChildNode(rail)
        return root
    }
    static func jumpStandardWing(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpWingGeo"
        let wing = SCNNode(geometry: SCNBox(width: 0.15, height: 1.2, length: 0.5, chamferRadius: 0.02))
        wing.geometry?.firstMaterial = material; wing.position.y = 0.6; wing.castsShadow = true; root.addChildNode(wing)
        return root
    }
    static func jumpStandardFlowerBox(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpFlower-\(index)"
        let box = SCNNode(geometry: SCNBox(width: 0.6, height: 0.25, length: 0.35, chamferRadius: 0.03))
        box.geometry?.firstMaterial = Materials3D.wood(); box.position.y = 0.12; box.castsShadow = true; root.addChildNode(box)
        for i in 0..<3 {
            let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
            bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35 + CGFloat(i) * 0.1, blue: 0.4, alpha: 1), roughness: 0.85)
            bloom.position = SCNVector3(Float(i) * 0.15 - 0.15, 0.3, 0); root.addChildNode(bloom)
        }
        return root
    }
    static func jumpStandardNumber(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpNum-\(index)"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.04))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.88, alpha: 1), roughness: 0.85)
        disc.eulerAngles.x = .pi / 2; root.addChildNode(disc); return root
    }
    static func jumpStandardGroundLine() -> SCNNode {
        let root = SCNNode(); root.name = "htJumpGroundGeo"
        let line = SCNNode(geometry: SCNBox(width: 3.2, height: 0.03, length: 0.15, chamferRadius: 0.01))
        line.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.35, alpha: 1), roughness: 0.9)
        line.position.y = 0.015; root.addChildNode(line); return root
    }
    static func jumpStandardFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpFlag-\(index)"
        let pole = softCapsule(radius: 0.012, height: 0.5, material: Materials3D.wood())
        pole.position.y = 0.25; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.18, height: 0.12, length: 0.015, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1) : UIColor(red: 0.25, green: 0.45, blue: 0.75, alpha: 1),
            roughness: 0.9)
        flag.position = SCNVector3(0.1, 0.45, 0); root.addChildNode(flag)
        return root
    }
    static func jumpStandardBase() -> SCNNode {
        let root = SCNNode(); root.name = "htJumpBaseGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.35, height: 0.1, length: 0.35, chamferRadius: 0.02))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.05; root.addChildNode(base); return root
    }
    static func jumpStandardFiller(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpFiller-\(index)"
        let plank = SCNNode(geometry: SCNBox(width: 2.8, height: 0.12, length: 0.06, chamferRadius: 0.015))
        plank.geometry?.firstMaterial = Materials3D.wood(); plank.castsShadow = true; root.addChildNode(plank)
        return root
    }
    static func jumpStandardShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htJumpShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.5, 1, 0.8); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func jumpStandardPin(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htJumpPin-\(index)"
        let pin = softCapsule(radius: 0.01, height: 0.15, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35))
        root.addChildNode(pin); return root
    }

    static func barrelPadDisc(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelPad-\(index)"
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.04))
        pad.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.48, blue: 0.38, alpha: 1), roughness: 0.95)
        pad.position.y = 0.02; root.addChildNode(pad); return root
    }
    static func barrelPadBarrel(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelBody-\(index)"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.9))
        barrel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.85)
        barrel.position.y = 0.45; barrel.castsShadow = true; root.addChildNode(barrel)
        for i in 0..<3 {
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.36, pipeRadius: 0.02))
            band.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
            band.eulerAngles.x = .pi / 2; band.position.y = Float(i) * 0.3 + 0.2; root.addChildNode(band)
        }
        return root
    }
    static func barrelPadCone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelCone-\(index)"
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.35))
        cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.15, alpha: 1), roughness: 0.85)
        cone.position.y = 0.18; root.addChildNode(cone); return root
    }
    static func barrelPadDust(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelDust-\(index)"
        let dust = SCNNode(geometry: SCNSphere(radius: 0.15))
        dust.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.62, blue: 0.48, alpha: 0.4), roughness: 0.98)
        dust.scale = SCNVector3(1.5, 0.3, 1.5); dust.castsShadow = false; root.addChildNode(dust)
        return root
    }
    static func barrelPadNumber(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelNum-\(index)"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.03))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 1), roughness: 0.85)
        disc.eulerAngles.x = .pi / 2; root.addChildNode(disc); return root
    }
    static func barrelPadFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelFlag-\(index)"
        let pole = softCapsule(radius: 0.012, height: 0.6, material: Materials3D.wood())
        pole.position.y = 0.3; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.015, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.9)
        flag.position = SCNVector3(0.1, 0.55, 0); root.addChildNode(flag)
        return root
    }
    static func barrelPadFence(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelFenceGeo"
        return picketRun(count: 4, spacing: 0.4, material: material)
    }
    static func barrelPadBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func barrelPadPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.03, length: 0.4, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.52, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func barrelPadClover() -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelCloverGeo"
        for i in 0..<3 {
            let leaf = SCNNode(geometry: SCNSphere(radius: 0.08))
            leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
            let ang = Float(i) * 2.1
            leaf.position = SCNVector3(cos(ang) * 0.1, 0.05, sin(ang) * 0.1)
            leaf.scale = SCNVector3(1.2, 0.4, 1.0); root.addChildNode(leaf)
        }
        return root
    }
    static func barrelPadShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 2.0); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func barrelPadTimer() -> SCNNode {
        let root = SCNNode(); root.name = "htBarrelTimerGeo"
        let pole = softCapsule(radius: 0.03, height: 1.5, material: Materials3D.wood())
        pole.position.y = 0.75; root.addChildNode(pole)
        let box = SCNNode(geometry: SCNBox(width: 0.3, height: 0.2, length: 0.08, chamferRadius: 0.015))
        box.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.22, blue: 0.25, alpha: 1), roughness: 0.7)
        box.position.y = 1.4; root.addChildNode(box)
        return root
    }

    static func dressageLetterBlock(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageLetter-\(index)"
        let block = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.15, chamferRadius: 0.025))
        block.geometry?.firstMaterial = material; block.position.y = 0.25; block.castsShadow = true; root.addChildNode(block)
        let face = SCNNode(geometry: SCNBox(width: 0.35, height: 0.4, length: 0.02, chamferRadius: 0.01))
        face.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.93, blue: 0.88, alpha: 1), roughness: 0.9)
        face.position = SCNVector3(0, 0.25, 0.09); root.addChildNode(face)
        return root
    }
    static func dressageLetterBase() -> SCNNode {
        let root = SCNNode(); root.name = "htDressageBaseGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.08))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.04; root.addChildNode(base); return root
    }
    static func dressageLetterFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageFlower-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.18))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.9)
        pot.position.y = 0.09; root.addChildNode(pot)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.07))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.4, blue: 0.5, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.25; root.addChildNode(bloom)
        return root
    }
    static func dressageLetterCone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageCone-\(index)"
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.015, bottomRadius: 0.08, height: 0.3))
        cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.15, alpha: 1), roughness: 0.85)
        cone.position.y = 0.15; root.addChildNode(cone); return root
    }
    static func dressageLetterRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageRailGeo"
        let rail = softRailBar(length: 2.0, radius: 0.03, material: material)
        rail.position.y = 0.4; root.addChildNode(rail); return root
    }
    static func dressageLetterCorner(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageCorner-\(index)"
        let post = softCapsule(radius: 0.04, height: 0.8, material: Materials3D.wood())
        post.position.y = 0.4; root.addChildNode(post)
        return root
    }
    static func dressageLetterPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDressagePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.03, length: 0.35, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func dressageLetterFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageFlag-\(index)"
        let pole = softCapsule(radius: 0.012, height: 0.7, material: Materials3D.wood())
        pole.position.y = 0.35; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.015, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.45, blue: 0.75, alpha: 1), roughness: 0.9)
        flag.position = SCNVector3(0.1, 0.6, 0); root.addChildNode(flag)
        return root
    }
    static func dressageLetterBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htDressageBenchGeo"
        let seat = SCNNode(geometry: SCNBox(width: 1.0, height: 0.08, length: 0.4, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.4; seat.castsShadow = true; root.addChildNode(seat)
        for x: Float in [-0.4, 0.4] {
            let leg = softCapsule(radius: 0.03, height: 0.4, material: material)
            leg.position = SCNVector3(x, 0.2, 0); root.addChildNode(leg)
        }
        return root
    }
    static func dressageLetterShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htDressageShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.5); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func dressageLetterCenter() -> SCNNode {
        let root = SCNNode(); root.name = "htDressageCenterGeo"
        let x = SCNNode(geometry: SCNBox(width: 0.6, height: 0.03, length: 0.08, chamferRadius: 0.01))
        x.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(x)
        let y = SCNNode(geometry: SCNBox(width: 0.08, height: 0.03, length: 0.6, chamferRadius: 0.01))
        y.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(y)
        return root
    }
    static func dressageLetterBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htDressageBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.1; b.castsShadow = true; root.addChildNode(b); return root
    }


    // MARK: - HT RaceStartingGate / FinishPost / PaddockShelter / RoundPen densify helpers

    static func raceGateFrame(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceGateFrameGeo"
        for x: Float in [-2.0, 2.0] {
            let post = softCapsule(radius: 0.08, height: 2.2, material: material)
            post.position = SCNVector3(x, 1.1, 0); post.castsShadow = true; root.addChildNode(post)
        }
        let beam = SCNNode(geometry: SCNBox(width: 4.2, height: 0.12, length: 0.2, chamferRadius: 0.02))
        beam.geometry?.firstMaterial = material; beam.position.y = 2.2; beam.castsShadow = true; root.addChildNode(beam)
        return root
    }
    static func raceGateStall(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceStall-\(index)"
        let panel = SCNNode(geometry: SCNBox(width: 0.08, height: 1.4, length: 1.0, chamferRadius: 0.015))
        panel.geometry?.firstMaterial = material; panel.position.y = 0.7; panel.castsShadow = true; root.addChildNode(panel)
        return root
    }
    static func raceGateDoor(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceDoor-\(index)"
        let door = SCNNode(geometry: SCNBox(width: 0.9, height: 1.2, length: 0.06, chamferRadius: 0.015))
        door.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.25)
        door.position.y = 0.6; door.castsShadow = true; root.addChildNode(door)
        return root
    }
    static func raceGateNumber(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceNum-\(index)"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.03))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.9, blue: 0.85, alpha: 1), roughness: 0.85)
        disc.eulerAngles.x = .pi / 2; root.addChildNode(disc); return root
    }
    static func raceGateBell() -> SCNNode {
        let root = SCNNode(); root.name = "htRaceBellGeo"
        let bell = SCNNode(geometry: SCNSphere(radius: 0.1))
        bell.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.6, blue: 0.25, alpha: 1), roughness: 0.35, metalness: 0.45)
        bell.scale = SCNVector3(1, 1.2, 1); root.addChildNode(bell); return root
    }
    static func raceGateFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceFlag-\(index)"
        let pole = softCapsule(radius: 0.015, height: 1.0, material: Materials3D.wood())
        pole.position.y = 0.5; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.3, height: 0.2, length: 0.02, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1) : UIColor(red: 0.95, green: 0.9, blue: 0.3, alpha: 1),
            roughness: 0.9)
        flag.position = SCNVector3(0.15, 0.9, 0); root.addChildNode(flag)
        return root
    }
    static func raceGateLight(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceLight-\(index)"
        let light = SCNNode(geometry: SCNSphere(radius: 0.06))
        light.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.3, green: 0.85, blue: 0.3, alpha: 1) : UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1),
            roughness: 0.4)
        light.castsShadow = false; root.addChildNode(light); return root
    }
    static func raceGatePlatform(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRacePlatGeo"
        let deck = SCNNode(geometry: SCNBox(width: 4.5, height: 0.1, length: 1.5, chamferRadius: 0.02))
        deck.geometry?.firstMaterial = material; deck.position.y = 0.05; deck.castsShadow = true; root.addChildNode(deck)
        return root
    }
    static func raceGateLever() -> SCNNode {
        let root = SCNNode(); root.name = "htRaceLeverGeo"
        let lever = softCapsule(radius: 0.02, height: 0.5, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.5, metalness: 0.35))
        lever.eulerAngles.z = 0.5; lever.position.y = 0.3; root.addChildNode(lever)
        return root
    }
    static func raceGateCone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaceCone-\(index)"
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.35))
        cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.15, alpha: 1), roughness: 0.85)
        cone.position.y = 0.18; root.addChildNode(cone); return root
    }
    static func raceGatePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRacePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.03, length: 0.4, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func raceGateShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htRaceGateShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(3.0, 1, 1.2); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func finishPostPole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFinishPoleGeo"
        let pole = softCapsule(radius: 0.07, height: 3.5, material: material)
        pole.position.y = 1.75; pole.castsShadow = true; root.addChildNode(pole)
        return root
    }
    static func finishPostBanner() -> SCNNode {
        let root = SCNNode(); root.name = "htFinishBannerGeo"
        let banner = SCNNode(geometry: SCNBox(width: 2.5, height: 0.5, length: 0.04, chamferRadius: 0.015))
        banner.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.2, blue: 0.2, alpha: 1), roughness: 0.9)
        banner.castsShadow = true; root.addChildNode(banner)
        return root
    }
    static func finishPostStripe(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFinishStripe-\(index)"
        let stripe = SCNNode(geometry: SCNBox(width: 0.16, height: 0.25, length: 0.02, chamferRadius: 0.005))
        stripe.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.95, green: 0.95, blue: 0.9, alpha: 1) : UIColor(red: 0.15, green: 0.15, blue: 0.18, alpha: 1),
            roughness: 0.9)
        root.addChildNode(stripe); return root
    }
    static func finishPostBase() -> SCNNode {
        let root = SCNNode(); root.name = "htFinishBaseGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.15))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.075; root.addChildNode(base); return root
    }
    static func finishPostFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFinishFlag-\(index)"
        let pole = softCapsule(radius: 0.015, height: 0.8, material: Materials3D.wood())
        pole.position.y = 0.4; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.28, height: 0.18, length: 0.02, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.45, blue: 0.75, alpha: 1), roughness: 0.9)
        flag.position = SCNVector3(0.14, 0.7, 0); root.addChildNode(flag)
        return root
    }
    static func finishPostClock() -> SCNNode {
        let root = SCNNode(); root.name = "htFinishClockGeo"
        let face = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.05))
        face.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.93, blue: 0.88, alpha: 1), roughness: 0.7)
        face.eulerAngles.x = .pi / 2; root.addChildNode(face)
        return root
    }
    static func finishPostRibbon(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFinishRibbon-\(index)"
        let colors: [UIColor] = [
            UIColor(red: 0.85, green: 0.75, blue: 0.3, alpha: 1),
            UIColor(red: 0.7, green: 0.7, blue: 0.75, alpha: 1),
            UIColor(red: 0.7, green: 0.45, blue: 0.3, alpha: 1)
        ]
        let ribbon = SCNNode(geometry: SCNBox(width: 0.08, height: 0.35, length: 0.02, chamferRadius: 0.005))
        ribbon.geometry?.firstMaterial = Materials3D.matte(colors[index % colors.count], roughness: 0.9)
        root.addChildNode(ribbon); return root
    }
    static func finishPostCone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFinishCone-\(index)"
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.35))
        cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.15, alpha: 1), roughness: 0.85)
        cone.position.y = 0.18; root.addChildNode(cone); return root
    }
    static func finishPostPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFinishPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.03, length: 0.4, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func finishPostCamera() -> SCNNode {
        let root = SCNNode(); root.name = "htFinishCamGeo"
        let cam = SCNNode(geometry: SCNBox(width: 0.15, height: 0.1, length: 0.2, chamferRadius: 0.02))
        cam.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.22, blue: 0.25, alpha: 1), roughness: 0.6)
        cam.castsShadow = true; root.addChildNode(cam)
        return root
    }
    static func finishPostShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htFinishShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 0.8); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func finishPostBall() -> SCNNode {
        let root = SCNNode(); root.name = "htFinishBallGeo"
        let ball = SCNNode(geometry: SCNSphere(radius: 0.1))
        ball.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.8, green: 0.7, blue: 0.35, alpha: 1), roughness: 0.35, metalness: 0.45)
        root.addChildNode(ball); return root
    }

    static func paddockShelterRoof(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockRoofGeo"
        let roof = SCNNode(geometry: SCNBox(width: 3.5, height: 0.1, length: 2.5, chamferRadius: 0.02))
        roof.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.85)
        roof.position.y = 2.0; roof.castsShadow = true; root.addChildNode(roof)
        return root
    }
    static func paddockShelterPosts(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockPostsGeo"
        for x: Float in [-1.5, 1.5] {
            for z: Float in [-1.0, 1.0] {
                let post = softCapsule(radius: 0.07, height: 2.0, material: material)
                post.position = SCNVector3(x, 1.0, z); post.castsShadow = true; root.addChildNode(post)
            }
        }
        return root
    }
    static func paddockShelterBack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockBackGeo"
        let wall = SCNNode(geometry: SCNBox(width: 3.4, height: 1.6, length: 0.08, chamferRadius: 0.02))
        wall.geometry?.firstMaterial = material; wall.position = SCNVector3(0, 0.8, -1.1); wall.castsShadow = true; root.addChildNode(wall)
        return root
    }
    static func paddockShelterHay() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockHayGeo"
        let bale = SCNNode(geometry: SCNBox(width: 0.8, height: 0.45, length: 0.5, chamferRadius: 0.04))
        bale.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        bale.position.y = 0.22; bale.castsShadow = true; root.addChildNode(bale)
        return root
    }
    static func paddockShelterTrough() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockTroughGeo"
        let trough = SCNNode(geometry: SCNBox(width: 1.2, height: 0.35, length: 0.45, chamferRadius: 0.04))
        trough.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.2)
        trough.position.y = 0.25; trough.castsShadow = true; root.addChildNode(trough)
        return root
    }
    static func paddockShelterBucket(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockBucket-\(index)"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func paddockShelterSalt() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockSaltGeo"
        let cube = SCNNode(geometry: SCNBox(width: 0.25, height: 0.25, length: 0.25, chamferRadius: 0.025))
        cube.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.92, blue: 0.88, alpha: 1), roughness: 0.85)
        cube.position.y = 0.12; root.addChildNode(cube); return root
    }
    static func paddockShelterFence(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockFenceGeo"
        return picketRun(count: 5, spacing: 0.4, material: material)
    }
    static func paddockShelterLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.12, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.12; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func paddockShelterPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func paddockShelterMat() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 3.0, height: 0.03, length: 2.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func paddockShelterShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddockShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.5, 1, 1.8); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func roundPenRail(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundRail-\(index)"
        let rail = softRailBar(length: 2.0, radius: 0.04, material: material)
        rail.position.y = 0.7; rail.castsShadow = true; root.addChildNode(rail)
        return root
    }
    static func roundPenPost(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundPost-\(index)"
        let post = softCapsule(radius: 0.06, height: 1.4, material: material)
        post.position.y = 0.7; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func roundPenGate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundGateGeo"
        let gate = SCNNode(geometry: SCNBox(width: 1.5, height: 1.2, length: 0.08, chamferRadius: 0.02))
        gate.geometry?.firstMaterial = material; gate.position.y = 0.6; gate.castsShadow = true; root.addChildNode(gate)
        return root
    }
    static func roundPenCenter() -> SCNNode {
        let root = SCNNode(); root.name = "htRoundCenterGeo"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.03))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.52, blue: 0.4, alpha: 1), roughness: 0.95)
        disc.position.y = 0.015; root.addChildNode(disc); return root
    }
    static func roundPenCone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundCone-\(index)"
        let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.1, height: 0.35))
        cone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.15, alpha: 1), roughness: 0.85)
        cone.position.y = 0.18; root.addChildNode(cone); return root
    }
    static func roundPenDust(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundDust-\(index)"
        let dust = SCNNode(geometry: SCNSphere(radius: 0.2))
        dust.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.62, blue: 0.48, alpha: 0.35), roughness: 0.98)
        dust.scale = SCNVector3(1.5, 0.25, 1.5); dust.castsShadow = false; root.addChildNode(dust)
        return root
    }
    static func roundPenBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htRoundBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.55, metalness: 0.25)
        b.position.y = 0.11; b.castsShadow = true; root.addChildNode(b); return root
    }
    static func roundPenMount() -> SCNNode {
        let root = SCNNode(); root.name = "htRoundMountGeo"
        let block = SCNNode(geometry: SCNBox(width: 0.6, height: 0.4, length: 0.4, chamferRadius: 0.03))
        block.geometry?.firstMaterial = Materials3D.wood(); block.position.y = 0.2; block.castsShadow = true; root.addChildNode(block)
        return root
    }
    static func roundPenFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundFlag-\(index)"
        let pole = softCapsule(radius: 0.012, height: 0.7, material: Materials3D.wood())
        pole.position.y = 0.35; root.addChildNode(pole)
        let flag = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.015, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.45, blue: 0.75, alpha: 1), roughness: 0.9)
        flag.position = SCNVector3(0.1, 0.6, 0); root.addChildNode(flag)
        return root
    }
    static func roundPenPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRoundPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.03, length: 0.35, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func roundPenShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htRoundShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.25), roughness: 0.98)
        d.scale = SCNVector3(4.0, 1, 4.0); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func roundPenLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htRoundLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.15, height: 0.05, length: 0.04, chamferRadius: 0.008))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(latch); return root
    }


    // MARK: - HT TrailMarker / BridgeRail / PicnicOverlook / MeadowBench densify helpers

    static func trailMarkerPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailPostGeo"
        let post = softCapsule(radius: 0.05, height: 1.5, material: material)
        post.position.y = 0.75; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func trailMarkerBoard(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 0.5, height: 0.3, length: 0.04, chamferRadius: 0.015))
        board.geometry?.firstMaterial = material; board.castsShadow = true; root.addChildNode(board)
        return root
    }
    static func trailMarkerArrow(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailArrow-\(index)"
        let shaft = SCNNode(geometry: SCNBox(width: 0.25, height: 0.04, length: 0.03, chamferRadius: 0.008))
        shaft.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.85)
        root.addChildNode(shaft)
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.06, height: 0.1))
        tip.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.85)
        tip.eulerAngles.z = -.pi / 2; tip.position.x = 0.15; root.addChildNode(tip)
        return root
    }
    static func trailMarkerBlaze(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailBlaze-\(index)"
        let blaze = SCNNode(geometry: SCNBox(width: 0.08, height: 0.15, length: 0.02, chamferRadius: 0.005))
        blaze.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.3, alpha: 1), roughness: 0.85)
        root.addChildNode(blaze); return root
    }
    static func trailMarkerStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailStone-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.12, length: 0.3, chamferRadius: 0.03))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        s.position.y = 0.06; s.castsShadow = true; root.addChildNode(s); return root
    }
    static func trailMarkerMile(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailMile-\(index)"
        let disc = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.03))
        disc.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.85)
        disc.eulerAngles.x = .pi / 2; root.addChildNode(disc); return root
    }
    static func trailMarkerFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.4, blue: 0.5, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.1; root.addChildNode(bloom)
        let stem = softCapsule(radius: 0.008, height: 0.15, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9))
        stem.position.y = 0.05; root.addChildNode(stem)
        return root
    }
    static func trailMarkerCairn(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailCairn-\(index)"
        for i in 0..<3 {
            let stone = SCNNode(geometry: SCNBox(width: CGFloat(0.2 - Double(i) * 0.04), height: 0.08, length: CGFloat(0.18 - Double(i) * 0.03), chamferRadius: 0.02))
            stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
            stone.position.y = Float(i) * 0.08 + 0.04; root.addChildNode(stone)
        }
        return root
    }
    static func trailMarkerLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htTrailLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func trailMarkerPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTrailPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.03, length: 0.35, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(s); return root
    }
    static func trailMarkerShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htTrailShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }
    static func trailMarkerBase() -> SCNNode {
        let root = SCNNode(); root.name = "htTrailBaseGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.1))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        base.position.y = 0.05; root.addChildNode(base); return root
    }

    static func bridgeRailPost(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgePost-\(index)"
        let post = softCapsule(radius: 0.05, height: 1.0, material: material)
        post.position.y = 0.5; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func bridgeRailBar(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeBar-\(index)"
        let bar = softRailBar(length: 1.5, radius: 0.03, material: material)
        bar.position.y = 0.7; bar.castsShadow = true; root.addChildNode(bar)
        return root
    }
    static func bridgeRailDeck(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeDeckGeo"
        let deck = SCNNode(geometry: SCNBox(width: 4.0, height: 0.1, length: 1.5, chamferRadius: 0.02))
        deck.geometry?.firstMaterial = material; deck.position.y = 0.05; deck.castsShadow = true; root.addChildNode(deck)
        return root
    }
    static func bridgeRailPlank(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgePlank-\(index)"
        let plank = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 1.4, chamferRadius: 0.015))
        plank.geometry?.firstMaterial = material; plank.castsShadow = true; root.addChildNode(plank)
        return root
    }
    static func bridgeRailBolt(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeBolt-\(index)"
        let bolt = SCNNode(geometry: SCNSphere(radius: 0.025))
        bolt.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(bolt); return root
    }
    static func bridgeRailCap(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeCap-\(index)"
        let cap = SCNNode(geometry: SCNSphere(radius: 0.06))
        cap.geometry?.firstMaterial = material; root.addChildNode(cap); return root
    }
    static func bridgeRailMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeMoss-\(index)"
        let moss = SCNNode(geometry: SCNSphere(radius: 0.08))
        moss.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.97)
        moss.scale = SCNVector3(1.4, 0.3, 0.8); root.addChildNode(moss); return root
    }
    static func bridgeRailLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func bridgeRailWater(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeWater-\(index)"
        let w = SCNNode(geometry: SCNCylinder(radius: CGFloat(0.3 + Double(index % 2) * 0.1), height: 0.02))
        w.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.55, blue: 0.7, alpha: 0.45), roughness: 0.2, metalness: 0.05)
        w.castsShadow = false; root.addChildNode(w); return root
    }
    static func bridgeRailFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.08; root.addChildNode(bloom)
        return root
    }
    static func bridgeRailShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htBridgeRailShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(3.5, 1, 1.5); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func bridgeRailEndPier() -> SCNNode {
        let root = SCNNode(); root.name = "htBridgePierGeo"
        let pier = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.4, chamferRadius: 0.03))
        pier.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        pier.position.y = 0.25; pier.castsShadow = true; root.addChildNode(pier)
        return root
    }

    static func picnicOverlookTable(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookTableGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 0.9, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material; top.position.y = 0.75; top.castsShadow = true; root.addChildNode(top)
        for x: Float in [-0.7, 0.7] {
            for z: Float in [-0.3, 0.3] {
                let leg = softCapsule(radius: 0.04, height: 0.75, material: material)
                leg.position = SCNVector3(x, 0.37, z); root.addChildNode(leg)
            }
        }
        return root
    }
    static func picnicOverlookBench(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookBench-\(index)"
        let seat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.06, length: 0.35, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.4; seat.castsShadow = true; root.addChildNode(seat)
        for x: Float in [-0.6, 0.6] {
            let leg = softCapsule(radius: 0.03, height: 0.4, material: material)
            leg.position = SCNVector3(x, 0.2, 0); root.addChildNode(leg)
        }
        return root
    }
    static func picnicOverlookCloth() -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookClothGeo"
        let cloth = SCNNode(geometry: SCNBox(width: 1.6, height: 0.03, length: 0.8, chamferRadius: 0.01))
        cloth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.55, alpha: 1), roughness: 0.92)
        cloth.position.y = 0.02; root.addChildNode(cloth); return root
    }
    static func picnicOverlookBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookBasketGeo"
        let basket = SCNNode(geometry: SCNBox(width: 0.4, height: 0.3, length: 0.3, chamferRadius: 0.03))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.15; basket.castsShadow = true; root.addChildNode(basket)
        return root
    }
    static func picnicOverlookUmbrella(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookUmbrellaGeo"
        let pole = softCapsule(radius: 0.03, height: 2.0, material: material)
        pole.position.y = 1.0; root.addChildNode(pole)
        let canopy = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 1.0, height: 0.3))
        canopy.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.4, blue: 0.35, alpha: 1), roughness: 0.85)
        canopy.position.y = 2.0; canopy.castsShadow = true; root.addChildNode(canopy)
        return root
    }
    static func picnicOverlookView(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookView-\(index)"
        let binoc = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.2))
        binoc.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.3)
        binoc.eulerAngles.z = .pi / 2; root.addChildNode(binoc)
        return root
    }
    static func picnicOverlookRail(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookRailGeo"
        let rail = softRailBar(length: 2.5, radius: 0.03, material: material)
        rail.position.y = 0.8; root.addChildNode(rail)
        for x: Float in [-1.1, 1.1] {
            let post = softCapsule(radius: 0.04, height: 0.9, material: material)
            post.position = SCNVector3(x, 0.45, 0); root.addChildNode(post)
        }
        return root
    }
    static func picnicOverlookFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.06))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.12; root.addChildNode(bloom)
        return root
    }
    static func picnicOverlookPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func picnicOverlookLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.12, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.12; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func picnicOverlookMat() -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookMatGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.5, height: 0.03, length: 2.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func picnicOverlookShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htOverlookShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 1.5); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func meadowBenchSeat(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowSeatGeo"
        let seat = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 0.45, chamferRadius: 0.02))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.4; seat.castsShadow = true; root.addChildNode(seat)
        return root
    }
    static func meadowBenchBack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowBackGeo"
        let back = SCNNode(geometry: SCNBox(width: 1.8, height: 0.5, length: 0.06, chamferRadius: 0.015))
        back.geometry?.firstMaterial = material; back.position = SCNVector3(0, 0.7, -0.2); back.castsShadow = true; root.addChildNode(back)
        return root
    }
    static func meadowBenchLeg(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowLeg-\(index)"
        let leg = softCapsule(radius: 0.04, height: 0.4, material: material)
        leg.position.y = 0.2; root.addChildNode(leg); return root
    }
    static func meadowBenchArm(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowArm-\(index)"
        let arm = softCapsule(radius: 0.03, height: 0.5, material: material)
        arm.position.y = 0.55; root.addChildNode(arm)
        let rest = softRailBar(length: 0.4, radius: 0.025, material: material)
        rest.position = SCNVector3(0, 0.75, 0); rest.eulerAngles.y = .pi / 2; root.addChildNode(rest)
        return root
    }
    static func meadowBenchCushion(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowCushion-\(index)"
        let c = SCNNode(geometry: SCNBox(width: 0.4, height: 0.08, length: 0.35, chamferRadius: 0.03))
        c.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1) : UIColor(red: 0.7, green: 0.55, blue: 0.4, alpha: 1),
            roughness: 0.93)
        c.position.y = 0.04; root.addChildNode(c); return root
    }
    static func meadowBenchFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.1; root.addChildNode(bloom)
        return root
    }
    static func meadowBenchPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func meadowBenchLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        return root
    }
    static func meadowBenchBook() -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowBookGeo"
        let book = SCNNode(geometry: SCNBox(width: 0.15, height: 0.03, length: 0.2, chamferRadius: 0.008))
        book.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(book); return root
    }
    static func meadowBenchHat() -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowHatGeo"
        let brim = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.02))
        brim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        root.addChildNode(brim)
        let crown = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
        crown.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        crown.position.y = 0.06; root.addChildNode(crown)
        return root
    }
    static func meadowBenchShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func meadowBenchGrass(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMeadowGrass-\(index)"
        let blade = taperedBlade(width: 0.04, height: 0.25, material: Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9), curve: 0.1)
        root.addChildNode(blade); return root
    }


    static func orchardLadderRails(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchRailsGeo"
        for x: Float in [-0.22, 0.22] {
            let rail = softCapsule(radius: 0.035, height: 2.4, material: material)
            rail.position = SCNVector3(x, 1.2, 0); rail.castsShadow = true; root.addChildNode(rail)
        }
        return root
    }
    static func orchardLadderRung(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchRung-\(index)"
        let rung = softRailBar(length: 0.5, radius: 0.025, material: material)
        rung.position.y = 0; root.addChildNode(rung); return root
    }
    static func orchardLadderFoot(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchFoot-\(index)"
        let foot = SCNNode(geometry: SCNBox(width: 0.12, height: 0.04, length: 0.2, chamferRadius: 0.01))
        foot.geometry?.firstMaterial = material; foot.position.y = 0.02; foot.castsShadow = true; root.addChildNode(foot)
        return root
    }
    static func orchardLadderApple(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchApple-\(index)"
        let apple = SCNNode(geometry: SCNSphere(radius: 0.06))
        apple.geometry?.firstMaterial = Materials3D.matte(
            index % 2 == 0 ? UIColor(red: 0.85, green: 0.25, blue: 0.2, alpha: 1) : UIColor(red: 0.9, green: 0.55, blue: 0.2, alpha: 1),
            roughness: 0.8)
        apple.position.y = 0.06; root.addChildNode(apple)
        return root
    }
    static func orchardLadderBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchBasketGeo"
        let basket = SCNNode(geometry: SCNBox(width: 0.45, height: 0.28, length: 0.35, chamferRadius: 0.03))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.14; basket.castsShadow = true; root.addChildNode(basket)
        return root
    }
    static func orchardLadderLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchLeaf-\(index)"
        let leaf = SCNNode(geometry: SCNBox(width: 0.08, height: 0.01, length: 0.12, chamferRadius: 0.005))
        leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.28, alpha: 1), roughness: 0.92)
        leaf.eulerAngles.y = Float(index) * 0.7; root.addChildNode(leaf); return root
    }
    static func orchardLadderProp(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchPropGeo"
        let prop = softCapsule(radius: 0.03, height: 1.2, material: material)
        prop.position.y = 0.6; prop.eulerAngles.z = 0.4; root.addChildNode(prop); return root
    }
    static func orchardLadderRope() -> SCNNode {
        let root = SCNNode(); root.name = "htOrchRopeGeo"
        let rope = softCapsule(radius: 0.015, height: 0.5, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        rope.position.y = 0.25; root.addChildNode(rope); return root
    }
    static func orchardLadderCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.4, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.175; crate.castsShadow = true; root.addChildNode(crate)
        return root
    }
    static func orchardLadderPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOrchPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func orchardLadderBase() -> SCNNode {
        let root = SCNNode(); root.name = "htOrchBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 0.8, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func orchardLadderShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htOrchShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func beeSkepDome() -> SCNNode {
        let root = SCNNode(); root.name = "htSkepDomeGeo"
        let dome = SCNNode(geometry: SCNSphere(radius: 0.4))
        dome.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.4, alpha: 1), roughness: 0.92)
        dome.scale = SCNVector3(1, 1.2, 1); dome.position.y = 0.48; dome.castsShadow = true; root.addChildNode(dome)
        return root
    }
    static func beeSkepBand(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSkepBand-\(index)"
        let band = SCNNode(geometry: SCNTorus(ringRadius: 0.38 - Float(index) * 0.02, pipeRadius: 0.02))
        band.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.9)
        root.addChildNode(band); return root
    }
    static func beeSkepStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSkepStandGeo"
        let stand = SCNNode(geometry: SCNBox(width: 0.7, height: 0.08, length: 0.7, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = material; stand.position.y = 0.04; stand.castsShadow = true; root.addChildNode(stand)
        return root
    }
    static func beeSkepEntrance() -> SCNNode {
        let root = SCNNode(); root.name = "htSkepEntranceGeo"
        let hole = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.08))
        hole.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.15, blue: 0.1, alpha: 1), roughness: 0.95)
        hole.eulerAngles.x = .pi / 2; root.addChildNode(hole); return root
    }
    static func beeSkepFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSkepFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.95, green: 0.75, blue: 0.2, alpha: 1),
             UIColor(red: 0.9, green: 0.45, blue: 0.55, alpha: 1),
             UIColor(red: 0.55, green: 0.7, blue: 0.9, alpha: 1)][index % 3], roughness: 0.85)
        bloom.position.y = 0.1; root.addChildNode(bloom)
        let stem = softCapsule(radius: 0.01, height: 0.12, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.25, alpha: 1), roughness: 0.9))
        stem.position.y = 0.06; root.addChildNode(stem); return root
    }
    static func beeSkepBee(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSkepBee-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.025))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.2, alpha: 1), roughness: 0.7)
        root.addChildNode(body)
        return root
    }
    static func beeSkepLid() -> SCNNode {
        let root = SCNNode(); root.name = "htSkepLidGeo"
        let lid = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.35, height: 0.15))
        lid.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.58, blue: 0.35, alpha: 1), roughness: 0.9)
        lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func beeSkepFence(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSkepFence-\(index)"
        let post = softCapsule(radius: 0.03, height: 0.5, material: material)
        post.position.y = 0.25; root.addChildNode(post)
        let rail = softRailBar(length: 0.45, radius: 0.02, material: material)
        rail.position.y = 0.35; root.addChildNode(rail); return root
    }
    static func beeSkepPollen() -> SCNNode {
        let root = SCNNode(); root.name = "htSkepPollenGeo"
        let dust = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.02))
        dust.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.8, blue: 0.4, alpha: 0.35), roughness: 0.98)
        root.addChildNode(dust); return root
    }
    static func beeSkepPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSkepPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func beeSkepBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSkepBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func beeSkepShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSkepShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func gardenHoseCoil() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseCoilGeo"
        for i in 0..<3 {
            let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.25 - Float(i) * 0.02, pipeRadius: 0.03))
            ring.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.75)
            ring.position.y = Float(i) * 0.04; ring.castsShadow = true; root.addChildNode(ring)
        }
        return root
    }
    static func gardenHoseReel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHoseReelGeo"
        let stand = softCapsule(radius: 0.04, height: 0.7, material: material)
        stand.position.y = 0.35; root.addChildNode(stand)
        let spool = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.25))
        spool.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
        spool.eulerAngles.z = .pi / 2; spool.position.y = 0.55; spool.castsShadow = true; root.addChildNode(spool)
        return root
    }
    static func gardenHoseNozzle() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseNozzleGeo"
        let tip = SCNNode(geometry: SCNCone(topRadius: 0.015, bottomRadius: 0.035, height: 0.12))
        tip.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4, metalness: 0.5)
        tip.eulerAngles.z = .pi / 2; tip.castsShadow = true; root.addChildNode(tip)
        return root
    }
    static func gardenHoseSpigot() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseSpigotGeo"
        let body = softCapsule(radius: 0.03, height: 0.25, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
        body.position.y = 0.12; root.addChildNode(body)
        let handle = softRailBar(length: 0.12, radius: 0.015, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
        handle.position = SCNVector3(0.08, 0.2, 0); root.addChildNode(handle)
        return root
    }
    static func gardenHoseSpray(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHoseSpray-\(index)"
        let drop = SCNNode(geometry: SCNSphere(radius: 0.02))
        drop.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.75, blue: 0.9, alpha: 0.55), roughness: 0.3)
        root.addChildNode(drop); return root
    }
    static func gardenHosePuddle() -> SCNNode {
        let root = SCNNode(); root.name = "htHosePuddleGeo"
        let puddle = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.015))
        puddle.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.65, alpha: 0.4), roughness: 0.25)
        puddle.scale = SCNVector3(1.4, 1, 1.0); root.addChildNode(puddle); return root
    }
    static func gardenHoseHook() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseHookGeo"
        let hook = softCapsule(radius: 0.015, height: 0.12, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.4))
        root.addChildNode(hook); return root
    }
    static func gardenHoseGloves() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseGlovesGeo"
        let glove = SCNNode(geometry: SCNBox(width: 0.12, height: 0.04, length: 0.18, chamferRadius: 0.015))
        glove.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.55, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(glove); return root
    }
    static func gardenHoseBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseBucketGeo"
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.28))
        bucket.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.5, blue: 0.55, alpha: 1), roughness: 0.7)
        bucket.position.y = 0.14; bucket.castsShadow = true; root.addChildNode(bucket)
        return root
    }
    static func gardenHosePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHosePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func gardenHoseBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func gardenHoseShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHoseShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.1); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func pottingBenchTop(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPotTopGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 0.7, chamferRadius: 0.02))
        top.geometry?.firstMaterial = material; top.position.y = 0.8; top.castsShadow = true; root.addChildNode(top)
        return root
    }
    static func pottingBenchLeg(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPotLeg-\(index)"
        let leg = softCapsule(radius: 0.04, height: 0.8, material: material)
        leg.position.y = 0.4; root.addChildNode(leg); return root
    }
    static func pottingBenchPot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.14))
        pot.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.7, green: 0.4, blue: 0.3, alpha: 1),
             UIColor(red: 0.55, green: 0.45, blue: 0.35, alpha: 1),
             UIColor(red: 0.6, green: 0.55, blue: 0.45, alpha: 1)][index % 3], roughness: 0.9)
        pot.position.y = 0.07; pot.castsShadow = true; root.addChildNode(pot)
        return root
    }
    static func pottingBenchSoil() -> SCNNode {
        let root = SCNNode(); root.name = "htPotSoilGeo"
        let soil = SCNNode(geometry: SCNBox(width: 0.5, height: 0.06, length: 0.3, chamferRadius: 0.02))
        soil.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.25, blue: 0.15, alpha: 1), roughness: 0.95)
        root.addChildNode(soil); return root
    }
    static func pottingBenchTool(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPotTool-\(index)"
        let handle = softCapsule(radius: 0.015, height: 0.25, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.06, height: 0.02, length: 0.08, chamferRadius: 0.005))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        head.position.x = 0.12; root.addChildNode(head)
        return root
    }
    static func pottingBenchShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 1.6, height: 0.05, length: 0.5, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf)
        return root
    }
    static func pottingBenchSeed(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotSeed-\(index)"
        let packet = SCNNode(geometry: SCNBox(width: 0.08, height: 0.1, length: 0.02, chamferRadius: 0.005))
        packet.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.4, green: 0.65, blue: 0.4, alpha: 1),
             UIColor(red: 0.85, green: 0.55, blue: 0.3, alpha: 1),
             UIColor(red: 0.55, green: 0.45, blue: 0.7, alpha: 1)][index % 3], roughness: 0.92)
        root.addChildNode(packet); return root
    }
    static func pottingBenchCan() -> SCNNode {
        let root = SCNNode(); root.name = "htPotCanGeo"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.2))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.75)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        let spout = softCapsule(radius: 0.02, height: 0.18, material: Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.75))
        spout.position = SCNVector3(0.12, 0.15, 0); spout.eulerAngles.z = -0.6; root.addChildNode(spout)
        return root
    }
    static func pottingBenchApron() -> SCNNode {
        let root = SCNNode(); root.name = "htPotApronGeo"
        let apron = SCNNode(geometry: SCNBox(width: 0.25, height: 0.4, length: 0.04, chamferRadius: 0.01))
        apron.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.7, blue: 0.55, alpha: 1), roughness: 0.93)
        root.addChildNode(apron); return root
    }
    static func pottingBenchPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func pottingBenchBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPotBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.0, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func pottingBenchShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.8, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }


    static func forestLanternPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLanternPostGeo"
        let post = softCapsule(radius: 0.05, height: 1.8, material: material)
        post.position.y = 0.9; post.castsShadow = true; root.addChildNode(post)
        return root
    }
    static func forestLanternCage() -> SCNNode {
        let root = SCNNode(); root.name = "htLanternCageGeo"
        let frame = SCNNode(geometry: SCNBox(width: 0.22, height: 0.3, length: 0.22, chamferRadius: 0.02))
        frame.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.55, metalness: 0.25)
        frame.castsShadow = true; root.addChildNode(frame); return root
    }
    static func forestLanternFlame() -> SCNNode {
        let root = SCNNode(); root.name = "htLanternFlameGeo"
        let flame = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.04, height: 0.12))
        flame.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.75, blue: 0.35, alpha: 0.9), roughness: 0.4)
        flame.position.y = 0.06; root.addChildNode(flame); return root
    }
    static func forestLanternGlass(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLanternGlass-\(index)"
        let pane = SCNNode(geometry: SCNBox(width: 0.18, height: 0.22, length: 0.02, chamferRadius: 0.005))
        pane.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 0.35), roughness: 0.2)
        pane.position.z = 0.11; root.addChildNode(pane); return root
    }
    static func forestLanternHook() -> SCNNode {
        let root = SCNNode(); root.name = "htLanternHookGeo"
        let hook = softCapsule(radius: 0.015, height: 0.15, material: Materials3D.satin(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.5, metalness: 0.3))
        root.addChildNode(hook); return root
    }
    static func forestLanternMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLanternMoss-\(index)"
        let m = SCNNode(geometry: SCNBox(width: 0.15, height: 0.03, length: 0.12, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func forestLanternMushroom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLanternMush-\(index)"
        let stem = softCapsule(radius: 0.02, height: 0.08, material: Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1), roughness: 0.9))
        stem.position.y = 0.04; root.addChildNode(stem)
        let cap = SCNNode(geometry: SCNSphere(radius: 0.05))
        cap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.85)
        cap.scale = SCNVector3(1, 0.5, 1); cap.position.y = 0.09; root.addChildNode(cap)
        return root
    }
    static func forestLanternLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLanternLeaf-\(index)"
        let leaf = SCNNode(geometry: SCNBox(width: 0.08, height: 0.01, length: 0.12, chamferRadius: 0.005))
        leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.92)
        leaf.eulerAngles.y = Float(index) * 0.6; root.addChildNode(leaf); return root
    }
    static func forestLanternPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLanternPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func forestLanternBase() -> SCNNode {
        let root = SCNNode(); root.name = "htLanternBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func forestLanternGlow() -> SCNNode {
        let root = SCNNode(); root.name = "htLanternGlowGeo"
        let glow = SCNNode(geometry: SCNSphere(radius: 0.15))
        glow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 0.2), roughness: 0.3)
        root.addChildNode(glow); return root
    }
    static func forestLanternShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htLanternShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func creekSteppingStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekStone-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.45, height: 0.12, length: 0.4, chamferRadius: 0.04))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        s.position.y = 0.06; s.castsShadow = true; root.addChildNode(s); return root
    }
    static func creekSteppingRipple(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekRipple-\(index)"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.2 + Float(index) * 0.05, pipeRadius: 0.01))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.7, blue: 0.8, alpha: 0.35), roughness: 0.25)
        root.addChildNode(r); return root
    }
    static func creekSteppingMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekMoss-\(index)"
        let m = SCNNode(geometry: SCNBox(width: 0.2, height: 0.03, length: 0.15, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func creekSteppingFern(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekFern-\(index)"
        let blade = taperedBlade(width: 0.06, height: 0.35, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9), curve: 0.15)
        root.addChildNode(blade); return root
    }
    static func creekSteppingBank() -> SCNNode {
        let root = SCNNode(); root.name = "htCreekBankGeo"
        let bank = SCNNode(geometry: SCNBox(width: 2.5, height: 0.15, length: 0.6, chamferRadius: 0.04))
        bank.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.95)
        bank.position.y = 0.075; root.addChildNode(bank); return root
    }
    static func creekSteppingLog(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekLogGeo"
        let log = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 1.2))
        log.geometry?.firstMaterial = material; log.eulerAngles.z = .pi / 2; log.castsShadow = true; root.addChildNode(log)
        return root
    }
    static func creekSteppingFish(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekFish-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.04))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.6, blue: 0.65, alpha: 1), roughness: 0.4, metalness: 0.2)
        body.scale = SCNVector3(1.5, 0.6, 0.8); root.addChildNode(body); return root
    }
    static func creekSteppingReed(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekReed-\(index)"
        let reed = softCapsule(radius: 0.012, height: 0.5, material: Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9))
        reed.position.y = 0.25; root.addChildNode(reed); return root
    }
    static func creekSteppingPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCreekPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func creekSteppingBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCreekBaseGeo"
        let water = SCNNode(geometry: SCNBox(width: 3.0, height: 0.04, length: 1.2, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.65, alpha: 0.45), roughness: 0.2)
        water.position.y = 0.02; root.addChildNode(water); return root
    }
    static func creekSteppingFroth() -> SCNNode {
        let root = SCNNode(); root.name = "htCreekFrothGeo"
        let froth = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.02))
        froth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.92, blue: 0.95, alpha: 0.5), roughness: 0.5)
        root.addChildNode(froth); return root
    }
    static func creekSteppingShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCreekShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(2.2, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func scarecrowExpandPost(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScarePostGeo"
        let post = softCapsule(radius: 0.05, height: 1.8, material: material)
        post.position.y = 0.9; post.castsShadow = true; root.addChildNode(post); return root
    }
    static func scarecrowExpandTorso() -> SCNNode {
        let root = SCNNode(); root.name = "htScareTorsoGeo"
        let torso = SCNNode(geometry: SCNBox(width: 0.4, height: 0.5, length: 0.25, chamferRadius: 0.04))
        torso.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.9)
        torso.castsShadow = true; root.addChildNode(torso); return root
    }
    static func scarecrowExpandHat() -> SCNNode {
        let root = SCNNode(); root.name = "htScareHatGeo"
        let brim = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.03))
        brim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.9)
        root.addChildNode(brim)
        let crown = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.15))
        crown.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.9)
        crown.position.y = 0.08; root.addChildNode(crown); return root
    }
    static func scarecrowExpandArm(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScareArm-\(index)"
        let arm = softCapsule(radius: 0.03, height: 0.7, material: material)
        arm.eulerAngles.z = (index == 0 ? 0.9 : -0.9); root.addChildNode(arm); return root
    }
    static func scarecrowExpandShirt() -> SCNNode {
        let root = SCNNode(); root.name = "htScareShirtGeo"
        let shirt = SCNNode(geometry: SCNBox(width: 0.45, height: 0.45, length: 0.28, chamferRadius: 0.03))
        shirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.65, blue: 0.75, alpha: 1), roughness: 0.92)
        root.addChildNode(shirt); return root
    }
    static func scarecrowExpandPants() -> SCNNode {
        let root = SCNNode(); root.name = "htScarePantsGeo"
        for x: Float in [-0.1, 0.1] {
            let leg = softCapsule(radius: 0.06, height: 0.55, material: Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.9))
            leg.position = SCNVector3(x, 0, 0); root.addChildNode(leg)
        }
        return root
    }
    static func scarecrowExpandCrow(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htScareCrow-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.05))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.15, green: 0.15, blue: 0.18, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.7, 0.8); root.addChildNode(body); return root
    }
    static func scarecrowExpandPumpkin() -> SCNNode {
        let root = SCNNode(); root.name = "htScarePumpkinGeo"
        let pk = SCNNode(geometry: SCNSphere(radius: 0.18))
        pk.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.2, alpha: 1), roughness: 0.85)
        pk.scale = SCNVector3(1, 0.85, 1); pk.position.y = 0.15; pk.castsShadow = true; root.addChildNode(pk)
        return root
    }
    static func scarecrowExpandFence(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htScareFence-\(index)"
        let post = softCapsule(radius: 0.03, height: 0.6, material: material)
        post.position.y = 0.3; root.addChildNode(post)
        let rail = softRailBar(length: 0.45, radius: 0.02, material: material)
        rail.position.y = 0.4; root.addChildNode(rail); return root
    }
    static func scarecrowExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htScarePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func scarecrowExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htScareBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func scarecrowExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htScareShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.4, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func milkCanBody() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkBodyGeo"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.7))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.75, blue: 0.78, alpha: 1), roughness: 0.35, metalness: 0.55)
        body.position.y = 0.35; body.castsShadow = true; root.addChildNode(body)
        let neck = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.15))
        neck.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.75, blue: 0.78, alpha: 1), roughness: 0.35, metalness: 0.55)
        neck.position.y = 0.75; root.addChildNode(neck); return root
    }
    static func milkCanLid() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkLidGeo"
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.05))
        lid.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.7, blue: 0.73, alpha: 1), roughness: 0.35, metalness: 0.55)
        root.addChildNode(lid); return root
    }
    static func milkCanHandle() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkHandleGeo"
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.015))
        handle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.65, green: 0.65, blue: 0.68, alpha: 1), roughness: 0.4, metalness: 0.5)
        handle.eulerAngles.x = .pi / 2; root.addChildNode(handle); return root
    }
    static func milkCanSpout() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkSpoutGeo"
        let spout = softCapsule(radius: 0.025, height: 0.12, material: Materials3D.satin(UIColor(red: 0.7, green: 0.7, blue: 0.73, alpha: 1), roughness: 0.35, metalness: 0.55))
        spout.eulerAngles.z = .pi / 2; root.addChildNode(spout); return root
    }
    static func milkCanCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMilkCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.5, height: 0.35, length: 0.4, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.175; crate.castsShadow = true; root.addChildNode(crate)
        return root
    }
    static func milkCanChurn(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMilkChurnGeo"
        let churn = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.55))
        churn.geometry?.firstMaterial = material; churn.position.y = 0.275; churn.castsShadow = true; root.addChildNode(churn)
        let plunger = softCapsule(radius: 0.02, height: 0.7, material: material)
        plunger.position.y = 0.55; root.addChildNode(plunger); return root
    }
    static func milkCanPail() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkPailGeo"
        let pail = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.25))
        pail.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.7, blue: 0.73, alpha: 1), roughness: 0.4, metalness: 0.5)
        pail.position.y = 0.125; pail.castsShadow = true; root.addChildNode(pail); return root
    }
    static func milkCanStool(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMilkStoolGeo"
        let seat = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.05))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.35; seat.castsShadow = true; root.addChildNode(seat)
        for i in 0..<3 {
            let leg = softCapsule(radius: 0.02, height: 0.35, material: material)
            let a = Float(i) * 2.1
            leg.position = SCNVector3(cos(a) * 0.12, 0.175, sin(a) * 0.12); root.addChildNode(leg)
        }
        return root
    }
    static func milkCanHay(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMilkHay-\(index)"
        let hay = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.15, chamferRadius: 0.02))
        hay.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(hay); return root
    }
    static func milkCanPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMilkPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func milkCanBase() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.03, length: 1.2, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func milkCanShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htMilkShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.2); d.castsShadow = false; root.addChildNode(d); return root
    }


    static func butterChurnBarrel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnBarrelGeo"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.75))
        barrel.geometry?.firstMaterial = material; barrel.position.y = 0.375; barrel.castsShadow = true; root.addChildNode(barrel)
        for i in 0..<3 {
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.29, pipeRadius: 0.015))
            band.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.42, blue: 0.38, alpha: 1), roughness: 0.5, metalness: 0.35)
            band.position.y = 0.15 + Float(i) * 0.22; root.addChildNode(band)
        }
        return root
    }
    static func butterChurnLid(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnLidGeo"
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.06))
        lid.geometry?.firstMaterial = material; lid.castsShadow = true; root.addChildNode(lid)
        return root
    }
    static func butterChurnPlunger(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnPlungerGeo"
        let shaft = softCapsule(radius: 0.025, height: 1.1, material: material)
        shaft.position.y = 0.55; root.addChildNode(shaft)
        return root
    }
    static func butterChurnHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnHandleGeo"
        let handle = softRailBar(length: 0.35, radius: 0.03, material: material)
        root.addChildNode(handle); return root
    }
    static func butterChurnDash(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnDashGeo"
        let dash = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.08, chamferRadius: 0.01))
        dash.geometry?.firstMaterial = material; root.addChildNode(dash); return root
    }
    static func butterChurnBowl() -> SCNNode {
        let root = SCNNode(); root.name = "htChurnBowlGeo"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.12))
        bowl.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1), roughness: 0.9)
        bowl.position.y = 0.06; bowl.castsShadow = true; root.addChildNode(bowl)
        return root
    }
    static func butterChurnCloth() -> SCNNode {
        let root = SCNNode(); root.name = "htChurnClothGeo"
        let cloth = SCNNode(geometry: SCNBox(width: 0.4, height: 0.02, length: 0.35, chamferRadius: 0.01))
        cloth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.88, blue: 0.8, alpha: 1), roughness: 0.93)
        root.addChildNode(cloth); return root
    }
    static func butterChurnPaddle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnPaddleGeo"
        let handle = softCapsule(radius: 0.02, height: 0.4, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        let blade = SCNNode(geometry: SCNBox(width: 0.12, height: 0.02, length: 0.18, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = material; blade.position.x = 0.2; root.addChildNode(blade)
        return root
    }
    static func butterChurnCrock() -> SCNNode {
        let root = SCNNode(); root.name = "htChurnCrockGeo"
        let crock = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.28))
        crock.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.42, alpha: 1), roughness: 0.9)
        crock.position.y = 0.14; crock.castsShadow = true; root.addChildNode(crock)
        return root
    }
    static func butterChurnPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htChurnPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func butterChurnBase() -> SCNNode {
        let root = SCNNode(); root.name = "htChurnBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func butterChurnShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htChurnShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func wellBucketBody() -> SCNNode {
        let root = SCNNode(); root.name = "htWellBuckGeo"
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.32))
        bucket.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.5, blue: 0.42, alpha: 1), roughness: 0.55, metalness: 0.25)
        bucket.position.y = 0.16; bucket.castsShadow = true; root.addChildNode(bucket)
        return root
    }
    static func wellBucketRope() -> SCNNode {
        let root = SCNNode(); root.name = "htWellRopeGeo"
        let rope = softCapsule(radius: 0.015, height: 1.0, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        rope.position.y = 0.5; root.addChildNode(rope); return root
    }
    static func wellBucketWinch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWellWinchGeo"
        let drum = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.35))
        drum.geometry?.firstMaterial = material; drum.eulerAngles.z = .pi / 2; drum.castsShadow = true; root.addChildNode(drum)
        return root
    }
    static func wellBucketHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWellHandleGeo"
        let handle = softCapsule(radius: 0.025, height: 0.5, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle); return root
    }
    static func wellBucketWater() -> SCNNode {
        let root = SCNNode(); root.name = "htWellWaterGeo"
        let water = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.04))
        water.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.65, blue: 0.75, alpha: 0.55), roughness: 0.2)
        root.addChildNode(water); return root
    }
    static func wellBucketHook() -> SCNNode {
        let root = SCNNode(); root.name = "htWellHookGeo"
        let hook = softCapsule(radius: 0.015, height: 0.12, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4))
        root.addChildNode(hook); return root
    }
    static func wellBucketFrame(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWellFrameGeo"
        for x: Float in [-0.4, 0.4] {
            let post = softCapsule(radius: 0.04, height: 2.0, material: material)
            post.position = SCNVector3(x, 1.0, 0); root.addChildNode(post)
        }
        let cross = softRailBar(length: 0.9, radius: 0.035, material: material)
        cross.position.y = 1.9; root.addChildNode(cross)
        return root
    }
    static func wellBucketPulley() -> SCNNode {
        let root = SCNNode(); root.name = "htWellPulleyGeo"
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
        wheel.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.3)
        wheel.eulerAngles.x = .pi / 2; root.addChildNode(wheel); return root
    }
    static func wellBucketSplash(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWellSplash-\(index)"
        let drop = SCNNode(geometry: SCNSphere(radius: 0.025))
        drop.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.75, blue: 0.85, alpha: 0.5), roughness: 0.25)
        root.addChildNode(drop); return root
    }
    static func wellBucketPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWellPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func wellBucketBase() -> SCNNode {
        let root = SCNNode(); root.name = "htWellBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.95, map: TextureFactory3D.stonePavers)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func wellBucketShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWellShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func clotheslineExpandPost(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLinePost-\(index)"
        let post = softCapsule(radius: 0.05, height: 1.9, material: material)
        post.position.y = 0.95; post.castsShadow = true; root.addChildNode(post)
        let cross = softRailBar(length: 0.35, radius: 0.03, material: material)
        cross.position.y = 1.7; root.addChildNode(cross)
        return root
    }
    static func clotheslineExpandLine() -> SCNNode {
        let root = SCNNode(); root.name = "htLineWireGeo"
        let line = softCapsule(radius: 0.01, height: 3.5, material: Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.7))
        line.eulerAngles.z = .pi / 2; root.addChildNode(line); return root
    }
    static func clotheslineExpandSheet(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLineSheet-\(index)"
        let sheet = SCNNode(geometry: SCNBox(width: 0.7, height: 0.9, length: 0.03, chamferRadius: 0.01))
        sheet.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.95, green: 0.93, blue: 0.88, alpha: 1),
             UIColor(red: 0.85, green: 0.9, blue: 0.95, alpha: 1),
             UIColor(red: 0.95, green: 0.88, blue: 0.85, alpha: 1)][index % 3], roughness: 0.92)
        sheet.castsShadow = true; root.addChildNode(sheet); return root
    }
    static func clotheslineExpandPin(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLinePin-\(index)"
        let pin = SCNNode(geometry: SCNBox(width: 0.03, height: 0.06, length: 0.02, chamferRadius: 0.005))
        pin.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.85)
        root.addChildNode(pin); return root
    }
    static func clotheslineExpandBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLineBasketGeo"
        let basket = SCNNode(geometry: SCNBox(width: 0.45, height: 0.3, length: 0.35, chamferRadius: 0.03))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.15; basket.castsShadow = true; root.addChildNode(basket)
        return root
    }
    static func clotheslineExpandPegBag() -> SCNNode {
        let root = SCNNode(); root.name = "htLinePegsGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.12, chamferRadius: 0.015))
        box.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        root.addChildNode(box); return root
    }
    static func clotheslineExpandTowel() -> SCNNode {
        let root = SCNNode(); root.name = "htLineTowelGeo"
        let towel = SCNNode(geometry: SCNBox(width: 0.4, height: 0.7, length: 0.025, chamferRadius: 0.01))
        towel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.7, blue: 0.65, alpha: 1), roughness: 0.92)
        towel.castsShadow = true; root.addChildNode(towel); return root
    }
    static func clotheslineExpandShirt() -> SCNNode {
        let root = SCNNode(); root.name = "htLineShirtGeo"
        let shirt = SCNNode(geometry: SCNBox(width: 0.45, height: 0.55, length: 0.04, chamferRadius: 0.015))
        shirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.75, blue: 0.85, alpha: 1), roughness: 0.92)
        shirt.castsShadow = true; root.addChildNode(shirt); return root
    }
    static func clotheslineExpandProp(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLinePropGeo"
        let prop = softCapsule(radius: 0.03, height: 1.7, material: material)
        prop.position.y = 0.85; prop.eulerAngles.z = 0.2; root.addChildNode(prop); return root
    }
    static func clotheslineExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLinePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func clotheslineExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htLineBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 4.0, height: 0.03, length: 1.2, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func clotheslineExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htLineShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(3.0, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func firewoodStackLog(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodLog-\(index)"
        let log = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.9))
        log.geometry?.firstMaterial = material; log.eulerAngles.z = .pi / 2; log.castsShadow = true; root.addChildNode(log)
        return root
    }
    static func firewoodStackEnd(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodEnd-\(index)"
        let end = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.04))
        end.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.6, blue: 0.4, alpha: 1), roughness: 0.9)
        end.eulerAngles.z = .pi / 2; root.addChildNode(end); return root
    }
    static func firewoodStackRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodRackGeo"
        for x: Float in [-0.55, 0.55] {
            let post = softCapsule(radius: 0.04, height: 0.7, material: material)
            post.position = SCNVector3(x, 0.35, 0); root.addChildNode(post)
        }
        let rail = softRailBar(length: 1.2, radius: 0.03, material: material)
        rail.position.y = 0.15; root.addChildNode(rail)
        return root
    }
    static func firewoodStackAxe(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodAxeGeo"
        let handle = softCapsule(radius: 0.025, height: 0.7, material: material)
        handle.position.y = 0.35; handle.eulerAngles.z = 0.3; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.15, height: 0.08, length: 0.04, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.4, metalness: 0.5)
        head.position = SCNVector3(0.05, 0.65, 0); root.addChildNode(head)
        return root
    }
    static func firewoodStackChip(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodChip-\(index)"
        let chip = SCNNode(geometry: SCNBox(width: 0.08, height: 0.02, length: 0.05, chamferRadius: 0.005))
        chip.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.92)
        chip.eulerAngles.y = Float(index) * 0.8; root.addChildNode(chip); return root
    }
    static func firewoodStackKindling(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodKindlingGeo"
        let bundle = SCNNode(geometry: SCNBox(width: 0.3, height: 0.15, length: 0.2, chamferRadius: 0.02))
        bundle.geometry?.firstMaterial = material; bundle.position.y = 0.075; bundle.castsShadow = true; root.addChildNode(bundle)
        return root
    }
    static func firewoodStackCover() -> SCNNode {
        let root = SCNNode(); root.name = "htWoodCoverGeo"
        let cover = SCNNode(geometry: SCNBox(width: 1.3, height: 0.03, length: 0.5, chamferRadius: 0.01))
        cover.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.35, alpha: 1), roughness: 0.9)
        cover.castsShadow = true; root.addChildNode(cover); return root
    }
    static func firewoodStackBark(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodBark-\(index)"
        let bark = SCNNode(geometry: SCNBox(width: 0.1, height: 0.02, length: 0.15, chamferRadius: 0.005))
        bark.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.95)
        root.addChildNode(bark); return root
    }
    static func firewoodStackStump(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodStumpGeo"
        let stump = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.35))
        stump.geometry?.firstMaterial = material; stump.position.y = 0.175; stump.castsShadow = true; root.addChildNode(stump)
        return root
    }
    static func firewoodStackPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWoodPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func firewoodStackBase() -> SCNNode {
        let root = SCNNode(); root.name = "htWoodBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.03, length: 0.9, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func firewoodStackShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWoodShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }


    static func woodpileLog(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPileLog-\(index)"
        let log = SCNNode(geometry: SCNCylinder(radius: 0.09, height: 0.85))
        log.geometry?.firstMaterial = material; log.eulerAngles.z = .pi / 2; log.castsShadow = true; root.addChildNode(log)
        return root
    }
    static func woodpileTarp() -> SCNNode {
        let root = SCNNode(); root.name = "htPileTarpGeo"
        let tarp = SCNNode(geometry: SCNBox(width: 1.4, height: 0.03, length: 0.7, chamferRadius: 0.01))
        tarp.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.9)
        tarp.castsShadow = true; root.addChildNode(tarp); return root
    }
    static func woodpileStake(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPileStake-\(index)"
        let stake = softCapsule(radius: 0.035, height: 0.8, material: material)
        stake.position.y = 0.4; root.addChildNode(stake); return root
    }
    static func woodpileSplinter(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPileSplinter-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.1, height: 0.02, length: 0.04, chamferRadius: 0.005))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.92)
        s.eulerAngles.y = Float(index) * 0.7; root.addChildNode(s); return root
    }
    static func woodpileWheel(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPileWheelGeo"
        let wheel = SCNNode(geometry: SCNTorus(ringRadius: 0.22, pipeRadius: 0.03))
        wheel.geometry?.firstMaterial = material; wheel.eulerAngles.y = .pi / 2; wheel.castsShadow = true; root.addChildNode(wheel)
        return root
    }
    static func woodpileSaw(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPileSawGeo"
        let handle = softCapsule(radius: 0.02, height: 0.35, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        let blade = SCNNode(geometry: SCNBox(width: 0.4, height: 0.02, length: 0.06, chamferRadius: 0.005))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4, metalness: 0.5)
        blade.position.x = 0.25; root.addChildNode(blade); return root
    }
    static func woodpileTwine() -> SCNNode {
        let root = SCNNode(); root.name = "htPileTwineGeo"
        let twine = softCapsule(radius: 0.012, height: 1.0, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        twine.eulerAngles.z = .pi / 2; root.addChildNode(twine); return root
    }
    static func woodpileMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPileMoss-\(index)"
        let m = SCNNode(geometry: SCNBox(width: 0.15, height: 0.03, length: 0.12, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func woodpileCrate(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPileCrateGeo"
        let crate = SCNNode(geometry: SCNBox(width: 0.4, height: 0.3, length: 0.35, chamferRadius: 0.02))
        crate.geometry?.firstMaterial = material; crate.position.y = 0.15; crate.castsShadow = true; root.addChildNode(crate)
        return root
    }
    static func woodpilePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPilePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func woodpileBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPileBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.03, length: 0.9, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func woodpileShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPileShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func compostBinBody(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCompBinGeo"
        let bin = SCNNode(geometry: SCNBox(width: 0.9, height: 0.8, length: 0.7, chamferRadius: 0.03))
        bin.geometry?.firstMaterial = material; bin.position.y = 0.4; bin.castsShadow = true; root.addChildNode(bin)
        return root
    }
    static func compostBinLid(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCompLidGeo"
        let lid = SCNNode(geometry: SCNBox(width: 0.95, height: 0.05, length: 0.75, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func compostBinHeap() -> SCNNode {
        let root = SCNNode(); root.name = "htCompHeapGeo"
        let heap = SCNNode(geometry: SCNSphere(radius: 0.3))
        heap.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.28, blue: 0.18, alpha: 1), roughness: 0.96)
        heap.scale = SCNVector3(1.2, 0.7, 1.0); root.addChildNode(heap); return root
    }
    static func compostBinSlat(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCompSlat-\(index)"
        let slat = SCNNode(geometry: SCNBox(width: 0.85, height: 0.06, length: 0.04, chamferRadius: 0.01))
        slat.geometry?.firstMaterial = material; root.addChildNode(slat); return root
    }
    static func compostBinFork(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCompForkGeo"
        let handle = softCapsule(radius: 0.025, height: 1.0, material: material)
        handle.position.y = 0.5; handle.eulerAngles.z = 0.2; root.addChildNode(handle)
        for i in 0..<3 {
            let tine = softCapsule(radius: 0.01, height: 0.2, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
            tine.position = SCNVector3(Float(i - 1) * 0.04, 0.95, 0); root.addChildNode(tine)
        }
        return root
    }
    static func compostBinBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htCompBucketGeo"
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.28))
        bucket.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.8)
        bucket.position.y = 0.14; bucket.castsShadow = true; root.addChildNode(bucket)
        return root
    }
    static func compostBinLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCompLeaf-\(index)"
        let leaf = SCNNode(geometry: SCNBox(width: 0.08, height: 0.01, length: 0.12, chamferRadius: 0.005))
        leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.92)
        leaf.eulerAngles.y = Float(index) * 0.8; root.addChildNode(leaf); return root
    }
    static func compostBinWorm(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCompWorm-\(index)"
        let worm = softCapsule(radius: 0.01, height: 0.08, material: Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.85))
        worm.eulerAngles.z = .pi / 2; root.addChildNode(worm); return root
    }
    static func compostBinVent() -> SCNNode {
        let root = SCNNode(); root.name = "htCompVentGeo"
        let vent = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.04, chamferRadius: 0.01))
        vent.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.3)
        root.addChildNode(vent); return root
    }
    static func compostBinPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCompPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func compostBinBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCompBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func compostBinShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCompShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.3, 1, 1.1); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func chickenCoopExpandRoof(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopRoofGeo"
        let roof = SCNNode(geometry: SCNBox(width: 1.4, height: 0.06, length: 1.0, chamferRadius: 0.015))
        roof.geometry?.firstMaterial = material; roof.eulerAngles.z = 0.15; roof.castsShadow = true; root.addChildNode(roof)
        return root
    }
    static func chickenCoopExpandNest(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopNest-\(index)"
        let nest = SCNNode(geometry: SCNBox(width: 0.25, height: 0.15, length: 0.25, chamferRadius: 0.03))
        nest.geometry?.firstMaterial = material; nest.castsShadow = true; root.addChildNode(nest)
        let straw = SCNNode(geometry: SCNBox(width: 0.2, height: 0.04, length: 0.2, chamferRadius: 0.015))
        straw.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        straw.position.y = 0.08; root.addChildNode(straw); return root
    }
    static func chickenCoopExpandRamp(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopRampGeo"
        let ramp = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.8, chamferRadius: 0.01))
        ramp.geometry?.firstMaterial = material; ramp.castsShadow = true; root.addChildNode(ramp); return root
    }
    static func chickenCoopExpandWire(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopWire-\(index)"
        let post = softCapsule(radius: 0.025, height: 0.7, material: Materials3D.wood())
        post.position.y = 0.35; root.addChildNode(post)
        let wire = softRailBar(length: 0.45, radius: 0.008, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
        wire.position.y = 0.5; root.addChildNode(wire); return root
    }
    static func chickenCoopExpandFeed() -> SCNNode {
        let root = SCNNode(); root.name = "htCoopFeedGeo"
        let trough = SCNNode(geometry: SCNBox(width: 0.35, height: 0.12, length: 0.2, chamferRadius: 0.02))
        trough.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9)
        trough.position.y = 0.06; trough.castsShadow = true; root.addChildNode(trough); return root
    }
    static func chickenCoopExpandWaterer() -> SCNNode {
        let root = SCNNode(); root.name = "htCoopWaterGeo"
        let bowl = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.1))
        bowl.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.55, blue: 0.6, alpha: 1), roughness: 0.7)
        bowl.position.y = 0.05; bowl.castsShadow = true; root.addChildNode(bowl); return root
    }
    static func chickenCoopExpandHen(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopHen-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.08))
        body.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1),
             UIColor(red: 0.7, green: 0.55, blue: 0.4, alpha: 1),
             UIColor(red: 0.9, green: 0.85, blue: 0.75, alpha: 1)][index % 3], roughness: 0.88)
        body.scale = SCNVector3(1.2, 0.9, 1.0); body.position.y = 0.08; root.addChildNode(body)
        let comb = SCNNode(geometry: SCNSphere(radius: 0.02))
        comb.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.25, blue: 0.2, alpha: 1), roughness: 0.8)
        comb.position = SCNVector3(0.06, 0.14, 0); root.addChildNode(comb); return root
    }
    static func chickenCoopExpandEgg(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopEgg-\(index)"
        let egg = SCNNode(geometry: SCNSphere(radius: 0.03))
        egg.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.92, green: 0.88, blue: 0.78, alpha: 1), roughness: 0.7)
        egg.scale = SCNVector3(0.8, 1.1, 0.8); root.addChildNode(egg); return root
    }
    static func chickenCoopExpandPerch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopPerchGeo"
        let perch = softRailBar(length: 1.0, radius: 0.025, material: material)
        root.addChildNode(perch); return root
    }
    static func chickenCoopExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCoopPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func chickenCoopExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCoopBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.6, height: 0.03, length: 1.4, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func chickenCoopExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCoopShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.3); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func rainBarrelExpandBody() -> SCNNode {
        let root = SCNNode(); root.name = "htRainBarrelGeo"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.9))
        barrel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.75)
        barrel.position.y = 0.45; barrel.castsShadow = true; root.addChildNode(barrel)
        for i in 0..<3 {
            let band = SCNNode(geometry: SCNTorus(ringRadius: 0.36, pipeRadius: 0.015))
            band.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.35)
            band.position.y = 0.2 + Float(i) * 0.25; root.addChildNode(band)
        }
        return root
    }
    static func rainBarrelExpandSpigot() -> SCNNode {
        let root = SCNNode(); root.name = "htRainSpigotGeo"
        let body = softCapsule(radius: 0.025, height: 0.15, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
        body.eulerAngles.z = .pi / 2; root.addChildNode(body)
        let handle = softRailBar(length: 0.08, radius: 0.012, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
        handle.position = SCNVector3(0.1, 0.05, 0); root.addChildNode(handle); return root
    }
    static func rainBarrelExpandDownspout() -> SCNNode {
        let root = SCNNode(); root.name = "htRainSpoutGeo"
        let pipe = softCapsule(radius: 0.04, height: 0.8, material: Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.35))
        pipe.position.y = 0.4; root.addChildNode(pipe)
        let elbow = softCapsule(radius: 0.04, height: 0.25, material: Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5, metalness: 0.35))
        elbow.position = SCNVector3(0, 0, 0.12); elbow.eulerAngles.x = .pi / 2; root.addChildNode(elbow)
        return root
    }
    static func rainBarrelExpandLid() -> SCNNode {
        let root = SCNNode(); root.name = "htRainLidGeo"
        let lid = SCNNode(geometry: SCNCylinder(radius: 0.37, height: 0.05))
        lid.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.38, green: 0.42, blue: 0.38, alpha: 1), roughness: 0.8)
        lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func rainBarrelExpandStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htRainStandGeo"
        let stand = SCNNode(geometry: SCNBox(width: 0.8, height: 0.2, length: 0.8, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = material; stand.position.y = 0.1; stand.castsShadow = true; root.addChildNode(stand)
        return root
    }
    static func rainBarrelExpandWater() -> SCNNode {
        let root = SCNNode(); root.name = "htRainWaterGeo"
        let water = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.05))
        water.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.6, blue: 0.7, alpha: 0.5), roughness: 0.2)
        root.addChildNode(water); return root
    }
    static func rainBarrelExpandMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRainMoss-\(index)"
        let m = SCNNode(geometry: SCNBox(width: 0.1, height: 0.04, length: 0.08, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func rainBarrelExpandBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htRainBucketGeo"
        let bucket = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.25))
        bucket.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.5, blue: 0.45, alpha: 1), roughness: 0.75)
        bucket.position.y = 0.125; bucket.castsShadow = true; root.addChildNode(bucket); return root
    }
    static func rainBarrelExpandScreen() -> SCNNode {
        let root = SCNNode(); root.name = "htRainScreenGeo"
        let screen = SCNNode(geometry: SCNCylinder(radius: 0.32, height: 0.02))
        screen.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.6, green: 0.6, blue: 0.62, alpha: 0.6), roughness: 0.4, metalness: 0.3)
        root.addChildNode(screen); return root
    }
    static func rainBarrelExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRainPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func rainBarrelExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htRainBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func rainBarrelExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htRainShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }


    static func smokehouseExpandChimney() -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeChimGeo"
        let chim = SCNNode(geometry: SCNBox(width: 0.3, height: 0.8, length: 0.3, chamferRadius: 0.02))
        chim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        chim.position.y = 0.4; chim.castsShadow = true; root.addChildNode(chim); return root
    }
    static func smokehouseExpandRack(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeRack-\(index)"
        let rack = softRailBar(length: 0.8, radius: 0.02, material: material)
        root.addChildNode(rack); return root
    }
    static func smokehouseExpandMeat(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeMeat-\(index)"
        let meat = SCNNode(geometry: SCNBox(width: 0.1, height: 0.25, length: 0.08, chamferRadius: 0.02))
        meat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.85)
        meat.castsShadow = true; root.addChildNode(meat); return root
    }
    static func smokehouseExpandPuff(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokePuff-\(index)"
        let puff = SCNNode(geometry: SCNSphere(radius: 0.08 + Float(index) * 0.02))
        puff.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.7, blue: 0.72, alpha: 0.35), roughness: 0.95)
        root.addChildNode(puff); return root
    }
    static func smokehouseExpandDoor(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeDoorGeo"
        let door = SCNNode(geometry: SCNBox(width: 0.5, height: 0.9, length: 0.05, chamferRadius: 0.015))
        door.geometry?.firstMaterial = material; door.castsShadow = true; root.addChildNode(door); return root
    }
    static func smokehouseExpandWood(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeWood-\(index)"
        let log = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.4))
        log.geometry?.firstMaterial = material; log.eulerAngles.z = .pi / 2; log.castsShadow = true; root.addChildNode(log)
        return root
    }
    static func smokehouseExpandHook(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeHook-\(index)"
        let hook = softCapsule(radius: 0.012, height: 0.1, material: Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.45, metalness: 0.4))
        root.addChildNode(hook); return root
    }
    static func smokehouseExpandAsh() -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeAshGeo"
        let ash = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.02))
        ash.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.4, alpha: 0.7), roughness: 0.98)
        root.addChildNode(ash); return root
    }
    static func smokehouseExpandVent() -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeVentGeo"
        let vent = SCNNode(geometry: SCNBox(width: 0.2, height: 0.08, length: 0.15, chamferRadius: 0.01))
        vent.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.3)
        root.addChildNode(vent); return root
    }
    static func smokehouseExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSmokePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func smokehouseExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func smokehouseExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSmokeShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func grainSackBody(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainSack-\(index)"
        let sack = SCNNode(geometry: SCNBox(width: 0.35, height: 0.45, length: 0.3, chamferRadius: 0.06))
        sack.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.7, green: 0.6, blue: 0.4, alpha: 1),
             UIColor(red: 0.65, green: 0.58, blue: 0.42, alpha: 1),
             UIColor(red: 0.75, green: 0.65, blue: 0.45, alpha: 1)][index % 3], roughness: 0.93)
        sack.position.y = 0.225; sack.castsShadow = true; root.addChildNode(sack); return root
    }
    static func grainSackSpill() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainSpillGeo"
        let spill = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.02))
        spill.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.4, alpha: 0.8), roughness: 0.95)
        spill.scale = SCNVector3(1.4, 1, 1.0); root.addChildNode(spill); return root
    }
    static func grainSackScoop(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainScoopGeo"
        let handle = softCapsule(radius: 0.015, height: 0.3, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        let bowl = SCNNode(geometry: SCNSphere(radius: 0.08))
        bowl.geometry?.firstMaterial = material; bowl.scale = SCNVector3(1, 0.5, 1.2); bowl.position.x = 0.15; root.addChildNode(bowl)
        return root
    }
    static func grainSackTwine() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainTwineGeo"
        let twine = softCapsule(radius: 0.01, height: 0.4, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        twine.eulerAngles.z = .pi / 2; root.addChildNode(twine); return root
    }
    static func grainSackPallet(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainPalletGeo"
        let pal = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.8, chamferRadius: 0.01))
        pal.geometry?.firstMaterial = material; pal.position.y = 0.04; pal.castsShadow = true; root.addChildNode(pal)
        return root
    }
    static func grainSackLabel() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainLabelGeo"
        let label = SCNNode(geometry: SCNBox(width: 0.15, height: 0.1, length: 0.01, chamferRadius: 0.005))
        label.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.92)
        root.addChildNode(label); return root
    }
    static func grainSackMouse(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainMouse-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.03))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.3, 0.8, 1.0); root.addChildNode(body); return root
    }
    static func grainSackScale() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainScaleGeo"
        let base = SCNNode(geometry: SCNBox(width: 0.3, height: 0.05, length: 0.3, chamferRadius: 0.01))
        base.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        base.position.y = 0.025; root.addChildNode(base)
        let pan = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.03))
        pan.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4, metalness: 0.45)
        pan.position.y = 0.2; root.addChildNode(pan); return root
    }
    static func grainSackBroom(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainBroomGeo"
        let handle = softCapsule(radius: 0.02, height: 0.8, material: material)
        handle.position.y = 0.4; handle.eulerAngles.z = 0.3; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.08, chamferRadius: 0.02))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.95)
        head.position = SCNVector3(0.05, 0.05, 0); root.addChildNode(head); return root
    }
    static func grainSackPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGrainPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func grainSackBase() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func grainSackShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htGrainShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.1); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func herbDryingRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbRackGeo"
        for x: Float in [-0.6, 0.6] {
            let post = softCapsule(radius: 0.04, height: 1.5, material: material)
            post.position = SCNVector3(x, 0.75, 0); root.addChildNode(post)
        }
        let cross = softRailBar(length: 1.3, radius: 0.03, material: material)
        cross.position.y = 1.35; root.addChildNode(cross); return root
    }
    static func herbDryingBundle(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbBundle-\(index)"
        let colors = [
            UIColor(red: 0.4, green: 0.55, blue: 0.35, alpha: 1),
            UIColor(red: 0.55, green: 0.4, blue: 0.6, alpha: 1),
            UIColor(red: 0.7, green: 0.55, blue: 0.3, alpha: 1)
        ]
        let bundle = softCapsule(radius: 0.04, height: 0.35, material: Materials3D.matte(colors[index % 3], roughness: 0.9))
        root.addChildNode(bundle); return root
    }
    static func herbDryingTwine() -> SCNNode {
        let root = SCNNode(); root.name = "htHerbTwineGeo"
        let twine = softCapsule(radius: 0.008, height: 1.2, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        twine.eulerAngles.z = .pi / 2; root.addChildNode(twine); return root
    }
    static func herbDryingShelf(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbShelfGeo"
        let shelf = SCNNode(geometry: SCNBox(width: 1.2, height: 0.05, length: 0.4, chamferRadius: 0.015))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf); return root
    }
    static func herbDryingJar(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbJar-\(index)"
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.14))
        jar.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.8, blue: 0.75, alpha: 0.7), roughness: 0.3)
        jar.position.y = 0.07; jar.castsShadow = true; root.addChildNode(jar); return root
    }
    static func herbDryingLavender(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbLav-\(index)"
        let stem = softCapsule(radius: 0.01, height: 0.25, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9))
        stem.position.y = 0.125; root.addChildNode(stem)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.03))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.7, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.25; root.addChildNode(bloom); return root
    }
    static func herbDryingMint(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbMint-\(index)"
        let leaf = SCNNode(geometry: SCNBox(width: 0.06, height: 0.01, length: 0.1, chamferRadius: 0.005))
        leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.6, blue: 0.4, alpha: 1), roughness: 0.9)
        leaf.position.y = 0.08; root.addChildNode(leaf); return root
    }
    static func herbDryingBasket(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbBasketGeo"
        let basket = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.3, chamferRadius: 0.03))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.125; basket.castsShadow = true; root.addChildNode(basket)
        return root
    }
    static func herbDryingScissors() -> SCNNode {
        let root = SCNNode(); root.name = "htHerbScissorsGeo"
        let blade = SCNNode(geometry: SCNBox(width: 0.12, height: 0.02, length: 0.04, chamferRadius: 0.005))
        blade.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4, metalness: 0.5)
        root.addChildNode(blade); return root
    }
    static func herbDryingPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHerbPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func herbDryingBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHerbBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func herbDryingShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHerbShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func beeHiveExpandBox(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveBox-\(index)"
        let box = SCNNode(geometry: SCNBox(width: 0.5, height: 0.24, length: 0.4, chamferRadius: 0.015))
        box.geometry?.firstMaterial = material; box.castsShadow = true; root.addChildNode(box); return root
    }
    static func beeHiveExpandLid(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveLidGeo"
        let lid = SCNNode(geometry: SCNBox(width: 0.55, height: 0.06, length: 0.45, chamferRadius: 0.015))
        lid.geometry?.firstMaterial = material; lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func beeHiveExpandFrame(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveFrame-\(index)"
        let frame = SCNNode(geometry: SCNBox(width: 0.02, height: 0.2, length: 0.35, chamferRadius: 0.005))
        frame.geometry?.firstMaterial = material; root.addChildNode(frame)
        let wax = SCNNode(geometry: SCNBox(width: 0.01, height: 0.15, length: 0.3, chamferRadius: 0.002))
        wax.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.8, blue: 0.4, alpha: 0.7), roughness: 0.6)
        root.addChildNode(wax); return root
    }
    static func beeHiveExpandStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveStandGeo"
        let stand = SCNNode(geometry: SCNBox(width: 0.6, height: 0.15, length: 0.5, chamferRadius: 0.02))
        stand.geometry?.firstMaterial = material; stand.position.y = 0.075; stand.castsShadow = true; root.addChildNode(stand)
        return root
    }
    static func beeHiveExpandVeil() -> SCNNode {
        let root = SCNNode(); root.name = "htHiveVeilGeo"
        let hat = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.08))
        hat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 1), roughness: 0.9)
        root.addChildNode(hat)
        let mesh = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.2))
        mesh.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.8, green: 0.8, blue: 0.82, alpha: 0.4), roughness: 0.5)
        mesh.position.y = -0.12; root.addChildNode(mesh); return root
    }
    static func beeHiveExpandSmoker() -> SCNNode {
        let root = SCNNode(); root.name = "htHiveSmokerGeo"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.2))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.4)
        body.position.y = 0.1; body.castsShadow = true; root.addChildNode(body)
        let spout = softCapsule(radius: 0.02, height: 0.15, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.5, metalness: 0.4))
        spout.position = SCNVector3(0.1, 0.18, 0); spout.eulerAngles.z = -0.5; root.addChildNode(spout)
        return root
    }
    static func beeHiveExpandHoney(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveHoney-\(index)"
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.12))
        jar.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.7, blue: 0.25, alpha: 0.8), roughness: 0.35)
        jar.position.y = 0.06; jar.castsShadow = true; root.addChildNode(jar); return root
    }
    static func beeHiveExpandBee(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveBee-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.02))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.2, alpha: 1), roughness: 0.7)
        root.addChildNode(body); return root
    }
    static func beeHiveExpandFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHiveFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.95, green: 0.75, blue: 0.2, alpha: 1),
             UIColor(red: 0.9, green: 0.45, blue: 0.55, alpha: 1),
             UIColor(red: 0.55, green: 0.7, blue: 0.9, alpha: 1)][index % 3], roughness: 0.85)
        bloom.position.y = 0.1; root.addChildNode(bloom)
        let stem = softCapsule(radius: 0.01, height: 0.12, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.25, alpha: 1), roughness: 0.9))
        stem.position.y = 0.06; root.addChildNode(stem); return root
    }
    static func beeHiveExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHivePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func beeHiveExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHiveBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func beeHiveExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHiveShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }


    static func rootCellarExpandDoor(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarDoorGeo"
        let door = SCNNode(geometry: SCNBox(width: 0.9, height: 1.1, length: 0.08, chamferRadius: 0.02))
        door.geometry?.firstMaterial = material; door.position.y = 0.55; door.castsShadow = true; root.addChildNode(door)
        let handle = softCapsule(radius: 0.02, height: 0.1, material: Materials3D.satin(UIColor(red: 0.45, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.5, metalness: 0.3))
        handle.position = SCNVector3(0.35, 0.55, 0.06); handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        return root
    }
    static func rootCellarExpandStep(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarStep-\(index)"
        let step = SCNNode(geometry: SCNBox(width: 0.8, height: 0.12, length: 0.35, chamferRadius: 0.02))
        step.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        step.castsShadow = true; root.addChildNode(step); return root
    }
    static func rootCellarExpandShelf(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarShelf-\(index)"
        let shelf = SCNNode(geometry: SCNBox(width: 1.0, height: 0.05, length: 0.35, chamferRadius: 0.01))
        shelf.geometry?.firstMaterial = material; shelf.castsShadow = true; root.addChildNode(shelf); return root
    }
    static func rootCellarExpandJar(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarJar-\(index)"
        let jar = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.14))
        jar.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 0.75),
             UIColor(red: 0.4, green: 0.55, blue: 0.35, alpha: 0.75),
             UIColor(red: 0.85, green: 0.7, blue: 0.3, alpha: 0.75)][index % 3], roughness: 0.35)
        jar.position.y = 0.07; jar.castsShadow = true; root.addChildNode(jar); return root
    }
    static func rootCellarExpandBarrel(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarBarrel-\(index)"
        let barrel = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.45))
        barrel.geometry?.firstMaterial = material; barrel.position.y = 0.225; barrel.castsShadow = true; root.addChildNode(barrel)
        return root
    }
    static func rootCellarExpandLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htCellarLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.12, height: 0.18, length: 0.12, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.castsShadow = true; root.addChildNode(body); return root
    }
    static func rootCellarExpandPotato(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarPotato-\(index)"
        let pot = SCNNode(geometry: SCNSphere(radius: 0.05))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.9)
        pot.scale = SCNVector3(1.2, 0.9, 1.0); root.addChildNode(pot); return root
    }
    static func rootCellarExpandOnion(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarOnion-\(index)"
        let onion = SCNNode(geometry: SCNSphere(radius: 0.04))
        onion.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.45, alpha: 1), roughness: 0.85)
        root.addChildNode(onion); return root
    }
    static func rootCellarExpandVent() -> SCNNode {
        let root = SCNNode(); root.name = "htCellarVentGeo"
        let vent = SCNNode(geometry: SCNBox(width: 0.25, height: 0.1, length: 0.15, chamferRadius: 0.01))
        vent.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5, metalness: 0.3)
        root.addChildNode(vent); return root
    }
    static func rootCellarExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCellarPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func rootCellarExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCellarBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.5, height: 0.03, length: 1.2, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func rootCellarExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCellarShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func mapBoardPanel() -> SCNNode {
        let root = SCNNode(); root.name = "htMapBoardGeo"
        let board = SCNNode(geometry: SCNBox(width: 1.2, height: 0.9, length: 0.04, chamferRadius: 0.01))
        board.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.78, blue: 0.6, alpha: 1), roughness: 0.9)
        board.castsShadow = true; root.addChildNode(board); return root
    }
    static func mapBoardFrame(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMapFrameGeo"
        for (w, h, x, y): (CGFloat, CGFloat, Float, Float) in [
            (1.28, 0.06, 0, 0.48), (1.28, 0.06, 0, -0.48),
            (0.06, 0.96, -0.61, 0), (0.06, 0.96, 0.61, 0)
        ] {
            let bar = SCNNode(geometry: SCNBox(width: w, height: h, length: 0.06, chamferRadius: 0.01))
            bar.geometry?.firstMaterial = material; bar.position = SCNVector3(x, y, 0); root.addChildNode(bar)
        }
        return root
    }
    static func mapBoardPin(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMapPin-\(index)"
        let pin = SCNNode(geometry: SCNSphere(radius: 0.025))
        pin.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.85, green: 0.25, blue: 0.2, alpha: 1),
             UIColor(red: 0.25, green: 0.45, blue: 0.8, alpha: 1),
             UIColor(red: 0.3, green: 0.65, blue: 0.35, alpha: 1)][index % 3], roughness: 0.7)
        root.addChildNode(pin); return root
    }
    static func mapBoardRibbon() -> SCNNode {
        let root = SCNNode(); root.name = "htMapRibbonGeo"
        let ribbon = SCNNode(geometry: SCNBox(width: 0.8, height: 0.04, length: 0.02, chamferRadius: 0.005))
        ribbon.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.3, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(ribbon); return root
    }
    static func mapBoardCompass() -> SCNNode {
        let root = SCNNode(); root.name = "htMapCompassGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.02))
        c.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.45, metalness: 0.3)
        root.addChildNode(c); return root
    }
    static func mapBoardLegend() -> SCNNode {
        let root = SCNNode(); root.name = "htMapLegendGeo"
        let legend = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.01, chamferRadius: 0.005))
        legend.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1), roughness: 0.92)
        root.addChildNode(legend); return root
    }
    static func mapBoardPost(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htMapPost-\(index)"
        let post = softCapsule(radius: 0.05, height: 1.8, material: material)
        post.position.y = 0.9; post.castsShadow = true; root.addChildNode(post); return root
    }
    static func mapBoardPencil() -> SCNNode {
        let root = SCNNode(); root.name = "htMapPencilGeo"
        let pencil = softCapsule(radius: 0.012, height: 0.2, material: Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.3, alpha: 1), roughness: 0.8))
        pencil.eulerAngles.z = .pi / 2; root.addChildNode(pencil); return root
    }
    static func mapBoardNote(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMapNote-\(index)"
        let note = SCNNode(geometry: SCNBox(width: 0.1, height: 0.08, length: 0.01, chamferRadius: 0.005))
        note.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.9, blue: 0.7, alpha: 1), roughness: 0.92)
        root.addChildNode(note); return root
    }
    static func mapBoardPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMapPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func mapBoardBase() -> SCNNode {
        let root = SCNNode(); root.name = "htMapBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.03, length: 0.8, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func mapBoardShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htMapShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.5, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.4, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func signPostPole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSignPostGeo"
        let post = softCapsule(radius: 0.06, height: 2.2, material: material)
        post.position.y = 1.1; post.castsShadow = true; root.addChildNode(post); return root
    }
    static func signPostArm(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSignArm-\(index)"
        let arm = softRailBar(length: 0.7, radius: 0.025, material: material)
        arm.position.x = 0.35; root.addChildNode(arm); return root
    }
    static func signPostPlaque(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSignPlaque-\(index)"
        let plaque = SCNNode(geometry: SCNBox(width: 0.55, height: 0.15, length: 0.04, chamferRadius: 0.01))
        plaque.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.75, green: 0.65, blue: 0.4, alpha: 1),
             UIColor(red: 0.55, green: 0.6, blue: 0.45, alpha: 1),
             UIColor(red: 0.65, green: 0.5, blue: 0.4, alpha: 1)][index % 3], roughness: 0.9)
        plaque.position.x = 0.4; plaque.castsShadow = true; root.addChildNode(plaque); return root
    }
    static func signPostArrow() -> SCNNode {
        let root = SCNNode(); root.name = "htSignArrowGeo"
        let arrow = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.08, height: 0.15))
        arrow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.85)
        arrow.eulerAngles.z = .pi / 2; root.addChildNode(arrow); return root
    }
    static func signPostFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSignFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.04))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.08; root.addChildNode(bloom); return root
    }
    static func signPostRing() -> SCNNode {
        let root = SCNNode(); root.name = "htSignRingGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.03))
        ring.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(ring); return root
    }
    static func signPostBird() -> SCNNode {
        let root = SCNNode(); root.name = "htSignBirdGeo"
        let body = SCNNode(geometry: SCNSphere(radius: 0.04))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.5, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.8, 1.0); root.addChildNode(body); return root
    }
    static func signPostIvy(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSignIvy-\(index)"
        let leaf = SCNNode(geometry: SCNBox(width: 0.06, height: 0.01, length: 0.08, chamferRadius: 0.005))
        leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(leaf); return root
    }
    static func signPostLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htSignLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.castsShadow = true; root.addChildNode(body); return root
    }
    static func signPostPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSignPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func signPostBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSignBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func signPostShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSignShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func wagonWheelRim(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelMainGeo"
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.5, pipeRadius: 0.05))
        rim.geometry?.firstMaterial = material; rim.castsShadow = true; root.addChildNode(rim); return root
    }
    static func wagonWheelHub(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelHubGeo"
        let hub = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.12))
        hub.geometry?.firstMaterial = material; hub.eulerAngles.x = .pi / 2; hub.castsShadow = true; root.addChildNode(hub)
        return root
    }
    static func wagonWheelSpoke(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelSpoke-\(index)"
        let spoke = softCapsule(radius: 0.02, height: 0.9, material: material)
        root.addChildNode(spoke); return root
    }
    static func wagonWheelIron() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelIronGeo"
        let iron = SCNNode(geometry: SCNTorus(ringRadius: 0.52, pipeRadius: 0.02))
        iron.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.45, metalness: 0.5)
        root.addChildNode(iron); return root
    }
    static func wagonWheelLean(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelLeanGeo"
        let lean = softCapsule(radius: 0.04, height: 1.0, material: material)
        lean.position.y = 0.5; lean.eulerAngles.z = 0.35; root.addChildNode(lean); return root
    }
    static func wagonWheelAxle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelAxleGeo"
        let axle = softCapsule(radius: 0.04, height: 0.8, material: material)
        axle.eulerAngles.z = .pi / 2; root.addChildNode(axle); return root
    }
    static func wagonWheelHay() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelHayGeo"
        let hay = SCNNode(geometry: SCNBox(width: 0.4, height: 0.2, length: 0.3, chamferRadius: 0.03))
        hay.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.65, blue: 0.35, alpha: 1), roughness: 0.95)
        hay.position.y = 0.1; hay.castsShadow = true; root.addChildNode(hay); return root
    }
    static func wagonWheelTool(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelTool-\(index)"
        let handle = softCapsule(radius: 0.015, height: 0.35, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.08, height: 0.03, length: 0.06, chamferRadius: 0.005))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4)
        head.position.x = 0.18; root.addChildNode(head); return root
    }
    static func wagonWheelFence(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelFence-\(index)"
        let post = softCapsule(radius: 0.03, height: 0.6, material: material)
        post.position.y = 0.3; root.addChildNode(post)
        let rail = softRailBar(length: 0.4, radius: 0.02, material: material)
        rail.position.y = 0.4; root.addChildNode(rail); return root
    }
    static func wagonWheelPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func wagonWheelBase() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.4, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func wagonWheelShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.2, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }


    static func horseShoeBody(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htShoeMain-\(index)"
        let shoe = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.03))
        shoe.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.55)
        shoe.scale = SCNVector3(1, 0.6, 1); shoe.eulerAngles.x = .pi / 2; shoe.castsShadow = true; root.addChildNode(shoe)
        return root
    }
    static func horseShoeNail(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htShoeNail-\(index)"
        let nail = softCapsule(radius: 0.008, height: 0.06, material: Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.4, metalness: 0.6))
        root.addChildNode(nail); return root
    }
    static func horseShoeRack(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htShoeRackGeo"
        let rack = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 0.15, chamferRadius: 0.02))
        rack.geometry?.firstMaterial = material; rack.position.y = 1.15; rack.castsShadow = true; root.addChildNode(rack)
        for x: Float in [-0.5, 0.5] {
            let post = softCapsule(radius: 0.04, height: 1.2, material: material)
            post.position = SCNVector3(x, 0.6, 0); root.addChildNode(post)
        }
        return root
    }
    static func horseShoeAnvil() -> SCNNode {
        let root = SCNNode(); root.name = "htShoeAnvilGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.4, height: 0.25, length: 0.2, chamferRadius: 0.02))
        body.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1), roughness: 0.4, metalness: 0.6)
        body.position.y = 0.35; body.castsShadow = true; root.addChildNode(body)
        let base = SCNNode(geometry: SCNBox(width: 0.3, height: 0.25, length: 0.25, chamferRadius: 0.02))
        base.geometry?.firstMaterial = Materials3D.wood(); base.position.y = 0.125; root.addChildNode(base)
        return root
    }
    static func horseShoeHammer(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htShoeHammerGeo"
        let handle = softCapsule(radius: 0.02, height: 0.4, material: material)
        handle.eulerAngles.z = .pi / 2; root.addChildNode(handle)
        let head = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.06, chamferRadius: 0.01))
        head.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.4, metalness: 0.55)
        head.position.x = 0.2; root.addChildNode(head); return root
    }
    static func horseShoeLucky() -> SCNNode {
        let root = SCNNode(); root.name = "htShoeLuckyGeo"
        let shoe = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.025))
        shoe.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.55, blue: 0.25, alpha: 1), roughness: 0.4, metalness: 0.5)
        shoe.scale = SCNVector3(1, 0.55, 1); shoe.eulerAngles.x = .pi / 2; root.addChildNode(shoe); return root
    }
    static func horseShoeSpark(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htShoeSpark-\(index)"
        let spark = SCNNode(geometry: SCNSphere(radius: 0.015))
        spark.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.4, alpha: 0.8), roughness: 0.3)
        root.addChildNode(spark); return root
    }
    static func horseShoeLeather() -> SCNNode {
        let root = SCNNode(); root.name = "htShoeLeatherGeo"
        let leather = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.2, chamferRadius: 0.01))
        leather.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.9)
        root.addChildNode(leather); return root
    }
    static func horseShoeBox(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htShoeBoxGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: 0.3, chamferRadius: 0.02))
        box.geometry?.firstMaterial = material; box.position.y = 0.125; box.castsShadow = true; root.addChildNode(box)
        return root
    }
    static func horseShoePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htShoePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func horseShoeBase() -> SCNNode {
        let root = SCNNode(); root.name = "htShoeBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 1.8, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func horseShoeShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htShoeShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func postboxBody() -> SCNNode {
        let root = SCNNode(); root.name = "htPostBoxGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.4, height: 0.35, length: 0.25, chamferRadius: 0.03))
        box.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.2, blue: 0.2, alpha: 1), roughness: 0.7)
        box.castsShadow = true; root.addChildNode(box)
        let roof = SCNNode(geometry: SCNBox(width: 0.45, height: 0.08, length: 0.3, chamferRadius: 0.015))
        roof.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.15, blue: 0.15, alpha: 1), roughness: 0.7)
        roof.position.y = 0.2; root.addChildNode(roof); return root
    }
    static func postboxFlag() -> SCNNode {
        let root = SCNNode(); root.name = "htPostFlagGeo"
        let flag = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.02, chamferRadius: 0.005))
        flag.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.2, alpha: 1), roughness: 0.8)
        root.addChildNode(flag)
        let arm = softCapsule(radius: 0.01, height: 0.15, material: Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.4))
        arm.eulerAngles.z = .pi / 2; arm.position.x = -0.08; root.addChildNode(arm); return root
    }
    static func postboxSlot() -> SCNNode {
        let root = SCNNode(); root.name = "htPostSlotGeo"
        let slot = SCNNode(geometry: SCNBox(width: 0.25, height: 0.03, length: 0.02, chamferRadius: 0.005))
        slot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1), roughness: 0.9)
        root.addChildNode(slot); return root
    }
    static func postboxPole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPostPoleGeo"
        let pole = softCapsule(radius: 0.05, height: 1.0, material: material)
        pole.position.y = 0.5; pole.castsShadow = true; root.addChildNode(pole); return root
    }
    static func postboxLetter(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPostLetter-\(index)"
        let letter = SCNNode(geometry: SCNBox(width: 0.1, height: 0.02, length: 0.07, chamferRadius: 0.005))
        letter.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.92)
        root.addChildNode(letter); return root
    }
    static func postboxDoor() -> SCNNode {
        let root = SCNNode(); root.name = "htPostDoorGeo"
        let door = SCNNode(geometry: SCNBox(width: 0.3, height: 0.2, length: 0.02, chamferRadius: 0.01))
        door.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.18, blue: 0.18, alpha: 1), roughness: 0.7)
        root.addChildNode(door); return root
    }
    static func postboxNumber() -> SCNNode {
        let root = SCNNode(); root.name = "htPostNumberGeo"
        let num = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.01, chamferRadius: 0.005))
        num.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.9, blue: 0.8, alpha: 1), roughness: 0.9)
        root.addChildNode(num); return root
    }
    static func postboxBird() -> SCNNode {
        let root = SCNNode(); root.name = "htPostBirdGeo"
        let body = SCNNode(geometry: SCNSphere(radius: 0.04))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.4, alpha: 1), roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.8, 1.0); root.addChildNode(body); return root
    }
    static func postboxFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPostFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.04))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.5, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.08; root.addChildNode(bloom); return root
    }
    static func postboxPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPostPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func postboxBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPostBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func postboxShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPostShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func lanternPostPole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLampPoleGeo"
        let pole = softCapsule(radius: 0.06, height: 2.3, material: material)
        pole.position.y = 1.15; pole.castsShadow = true; root.addChildNode(pole); return root
    }
    static func lanternPostCage() -> SCNNode {
        let root = SCNNode(); root.name = "htLampCageGeo"
        let cage = SCNNode(geometry: SCNBox(width: 0.22, height: 0.3, length: 0.22, chamferRadius: 0.02))
        cage.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.55, metalness: 0.25)
        cage.castsShadow = true; root.addChildNode(cage); return root
    }
    static func lanternPostFlame() -> SCNNode {
        let root = SCNNode(); root.name = "htLampFlameGeo"
        let flame = SCNNode(geometry: SCNCone(topRadius: 0.01, bottomRadius: 0.04, height: 0.12))
        flame.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.75, blue: 0.35, alpha: 0.9), roughness: 0.4)
        flame.position.y = 0.06; root.addChildNode(flame); return root
    }
    static func lanternPostArm(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htLampArmGeo"
        let arm = softRailBar(length: 0.5, radius: 0.03, material: material)
        root.addChildNode(arm); return root
    }
    static func lanternPostGlass(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLampGlass-\(index)"
        let pane = SCNNode(geometry: SCNBox(width: 0.18, height: 0.22, length: 0.02, chamferRadius: 0.005))
        pane.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 0.35), roughness: 0.2)
        pane.position.z = 0.11; root.addChildNode(pane); return root
    }
    static func lanternPostIvy(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLampIvy-\(index)"
        let leaf = SCNNode(geometry: SCNBox(width: 0.06, height: 0.01, length: 0.08, chamferRadius: 0.005))
        leaf.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(leaf); return root
    }
    static func lanternPostRing() -> SCNNode {
        let root = SCNNode(); root.name = "htLampRingGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.03))
        ring.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(ring); return root
    }
    static func lanternPostHook() -> SCNNode {
        let root = SCNNode(); root.name = "htLampHookGeo"
        let hook = softCapsule(radius: 0.015, height: 0.12, material: Materials3D.satin(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.5, metalness: 0.3))
        root.addChildNode(hook); return root
    }
    static func lanternPostGlow() -> SCNNode {
        let root = SCNNode(); root.name = "htLampGlowGeo"
        let glow = SCNNode(geometry: SCNSphere(radius: 0.15))
        glow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.5, alpha: 0.2), roughness: 0.3)
        root.addChildNode(glow); return root
    }
    static func lanternPostPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htLampPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func lanternPostBase() -> SCNNode {
        let root = SCNNode(); root.name = "htLampBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func lanternPostShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htLampShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func fenceGateExpandPost(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGatePost-\(index)"
        let post = softCapsule(radius: 0.08, height: 1.6, material: material)
        post.position.y = 0.8; post.castsShadow = true; root.addChildNode(post); return root
    }
    static func fenceGateExpandDoor(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGateDoorGeo"
        let door = SCNNode(geometry: SCNBox(width: 1.8, height: 1.2, length: 0.08, chamferRadius: 0.02))
        door.geometry?.firstMaterial = material; door.position.y = 0.6; door.castsShadow = true; root.addChildNode(door)
        return root
    }
    static func fenceGateExpandHinge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGateHinge-\(index)"
        let hinge = SCNNode(geometry: SCNBox(width: 0.08, height: 0.12, length: 0.06, chamferRadius: 0.01))
        hinge.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(hinge); return root
    }
    static func fenceGateExpandLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htGateLatchGeo"
        let latch = SCNNode(geometry: SCNBox(width: 0.15, height: 0.06, length: 0.05, chamferRadius: 0.01))
        latch.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4)
        root.addChildNode(latch); return root
    }
    static func fenceGateExpandRail(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGateRail-\(index)"
        let rail = softRailBar(length: 1.6, radius: 0.03, material: material)
        root.addChildNode(rail); return root
    }
    static func fenceGateExpandArch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htGateArchGeo"
        let arch = softRailBar(length: 2.2, radius: 0.05, material: material)
        root.addChildNode(arch); return root
    }
    static func fenceGateExpandSign() -> SCNNode {
        let root = SCNNode(); root.name = "htGateSignGeo"
        let sign = SCNNode(geometry: SCNBox(width: 0.5, height: 0.2, length: 0.04, chamferRadius: 0.01))
        sign.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.35, alpha: 1), roughness: 0.9)
        sign.castsShadow = true; root.addChildNode(sign); return root
    }
    static func fenceGateExpandFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGateFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.4, blue: 0.45, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.1; root.addChildNode(bloom); return root
    }
    static func fenceGateExpandRope() -> SCNNode {
        let root = SCNNode(); root.name = "htGateRopeGeo"
        let rope = softCapsule(radius: 0.015, height: 0.3, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        root.addChildNode(rope); return root
    }
    static func fenceGateExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGatePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.04, length: 0.35, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func fenceGateExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htGateBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.5, height: 0.03, length: 1.0, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func fenceGateExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htGateShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }


    static func birdHouseBody(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdHouseGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.35, height: 0.4, length: 0.3, chamferRadius: 0.02))
        body.geometry?.firstMaterial = material; body.castsShadow = true; root.addChildNode(body); return root
    }
    static func birdHouseRoof(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdRoofGeo"
        let roof = SCNNode(geometry: SCNBox(width: 0.45, height: 0.06, length: 0.4, chamferRadius: 0.015))
        roof.geometry?.firstMaterial = material; roof.eulerAngles.z = 0.15; roof.castsShadow = true; root.addChildNode(roof)
        return root
    }
    static func birdHouseHole() -> SCNNode {
        let root = SCNNode(); root.name = "htBirdHoleGeo"
        let hole = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.04))
        hole.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.15, green: 0.12, blue: 0.1, alpha: 1), roughness: 0.95)
        hole.eulerAngles.x = .pi / 2; root.addChildNode(hole); return root
    }
    static func birdHousePerch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdPerchGeo"
        let perch = softCapsule(radius: 0.015, height: 0.15, material: material)
        perch.eulerAngles.z = .pi / 2; root.addChildNode(perch); return root
    }
    static func birdHousePole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdPoleGeo"
        let pole = softCapsule(radius: 0.04, height: 1.5, material: material)
        pole.position.y = 0.75; pole.castsShadow = true; root.addChildNode(pole); return root
    }
    static func birdHouseBird(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdBird-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.04))
        body.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.3, green: 0.5, blue: 0.7, alpha: 1),
             UIColor(red: 0.85, green: 0.55, blue: 0.3, alpha: 1)][index % 2], roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.8, 1.0); root.addChildNode(body); return root
    }
    static func birdHouseNest() -> SCNNode {
        let root = SCNNode(); root.name = "htBirdNestGeo"
        let nest = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.03))
        nest.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.95)
        root.addChildNode(nest); return root
    }
    static func birdHouseFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.04))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.08; root.addChildNode(bloom); return root
    }
    static func birdHouseLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdLadderGeo"
        for x: Float in [-0.08, 0.08] {
            let rail = softCapsule(radius: 0.015, height: 0.8, material: material)
            rail.position = SCNVector3(x, 0.4, 0); root.addChildNode(rail)
        }
        return root
    }
    static func birdHousePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBirdPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func birdHouseBase() -> SCNNode {
        let root = SCNNode(); root.name = "htBirdBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func birdHouseShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htBirdShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func windChimeTube(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htChimeTube-\(index)"
        let tube = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.25 + Float(index) * 0.04))
        tube.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.6, blue: 0.35, alpha: 1), roughness: 0.4, metalness: 0.5)
        tube.castsShadow = true; root.addChildNode(tube); return root
    }
    static func windChimeDisk(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChimeDiskGeo"
        let disk = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.04))
        disk.geometry?.firstMaterial = material; disk.castsShadow = true; root.addChildNode(disk); return root
    }
    static func windChimeClapper() -> SCNNode {
        let root = SCNNode(); root.name = "htChimeClapperGeo"
        let clapper = SCNNode(geometry: SCNSphere(radius: 0.05))
        clapper.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(clapper); return root
    }
    static func windChimeString(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htChimeString-\(index)"
        let s = softCapsule(radius: 0.005, height: 0.2, material: Materials3D.matte(UIColor(red: 0.5, green: 0.45, blue: 0.35, alpha: 1), roughness: 0.9))
        root.addChildNode(s); return root
    }
    static func windChimeHook() -> SCNNode {
        let root = SCNNode(); root.name = "htChimeHookGeo"
        let hook = softCapsule(radius: 0.015, height: 0.12, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4))
        root.addChildNode(hook); return root
    }
    static func windChimeSail() -> SCNNode {
        let root = SCNNode(); root.name = "htChimeSailGeo"
        let sail = SCNNode(geometry: SCNBox(width: 0.15, height: 0.2, length: 0.02, chamferRadius: 0.005))
        sail.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(sail); return root
    }
    static func windChimeBead(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htChimeBead-\(index)"
        let bead = SCNNode(geometry: SCNSphere(radius: 0.02))
        bead.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.3, green: 0.55, blue: 0.7, alpha: 1),
             UIColor(red: 0.7, green: 0.35, blue: 0.4, alpha: 1)][index % 2], roughness: 0.7)
        root.addChildNode(bead); return root
    }
    static func windChimeBranch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htChimeBranchGeo"
        let branch = softCapsule(radius: 0.03, height: 0.5, material: material)
        branch.eulerAngles.z = .pi / 2; root.addChildNode(branch); return root
    }
    static func windChimeBell() -> SCNNode {
        let root = SCNNode(); root.name = "htChimeBellGeo"
        let bell = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.06, height: 0.1))
        bell.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.75, green: 0.65, blue: 0.3, alpha: 1), roughness: 0.4, metalness: 0.5)
        root.addChildNode(bell); return root
    }
    static func windChimePath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htChimePath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func windChimeBase() -> SCNNode {
        let root = SCNNode(); root.name = "htChimeBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func windChimeShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htChimeShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func birdFeederHopper() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedHopperGeo"
        let hopper = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.35))
        hopper.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.8, blue: 0.85, alpha: 0.7), roughness: 0.3)
        hopper.castsShadow = true; root.addChildNode(hopper); return root
    }
    static func birdFeederTray() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedTrayGeo"
        let tray = SCNNode(geometry: SCNCylinder(radius: 0.22, height: 0.04))
        tray.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9)
        tray.castsShadow = true; root.addChildNode(tray); return root
    }
    static func birdFeederSeed(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedSeed-\(index)"
        let seed = SCNNode(geometry: SCNSphere(radius: 0.015))
        seed.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.7, blue: 0.35, alpha: 1), roughness: 0.9)
        root.addChildNode(seed); return root
    }
    static func birdFeederRoof(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedRoofGeo"
        let roof = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.25, height: 0.15))
        roof.geometry?.firstMaterial = material; roof.castsShadow = true; root.addChildNode(roof); return root
    }
    static func birdFeederPole(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedPoleGeo"
        let pole = softCapsule(radius: 0.04, height: 1.3, material: material)
        pole.position.y = 0.65; pole.castsShadow = true; root.addChildNode(pole); return root
    }
    static func birdFeederBird(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedBird-\(index)"
        let body = SCNNode(geometry: SCNSphere(radius: 0.035))
        body.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1),
             UIColor(red: 0.4, green: 0.35, blue: 0.3, alpha: 1),
             UIColor(red: 0.85, green: 0.4, blue: 0.35, alpha: 1)][index % 3], roughness: 0.85)
        body.scale = SCNVector3(1.2, 0.8, 1.0); root.addChildNode(body); return root
    }
    static func birdFeederSquirrel() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedSquirrelGeo"
        let body = SCNNode(geometry: SCNSphere(radius: 0.06))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.9)
        body.scale = SCNVector3(1.0, 0.8, 1.3); body.position.y = 0.06; root.addChildNode(body)
        let tail = softCapsule(radius: 0.025, height: 0.15, material: Materials3D.matte(UIColor(red: 0.6, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.9))
        tail.position = SCNVector3(-0.08, 0.1, 0); tail.eulerAngles.z = 0.8; root.addChildNode(tail)
        return root
    }
    static func birdFeederPerch(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedPerchGeo"
        let perch = softRailBar(length: 0.35, radius: 0.015, material: material)
        root.addChildNode(perch); return root
    }
    static func birdFeederBaffle() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedBaffleGeo"
        let baffle = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.2, height: 0.2))
        baffle.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.45, metalness: 0.35)
        root.addChildNode(baffle); return root
    }
    static func birdFeederPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFeedPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func birdFeederBase() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func birdFeederShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htFeedShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func sundialExpandDial() -> SCNNode {
        let root = SCNNode(); root.name = "htSunDialGeo"
        let dial = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.04))
        dial.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.7, green: 0.65, blue: 0.5, alpha: 1), roughness: 0.5, metalness: 0.25)
        dial.castsShadow = true; root.addChildNode(dial); return root
    }
    static func sundialExpandGnomon() -> SCNNode {
        let root = SCNNode(); root.name = "htSunGnomonGeo"
        let gnomon = SCNNode(geometry: SCNBox(width: 0.03, height: 0.25, length: 0.15, chamferRadius: 0.005))
        gnomon.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.45, metalness: 0.3)
        gnomon.eulerAngles.x = -0.4; gnomon.position.y = 0.1; root.addChildNode(gnomon); return root
    }
    static func sundialExpandHour(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSunHour-\(index)"
        let mark = SCNNode(geometry: SCNBox(width: 0.02, height: 0.01, length: 0.06, chamferRadius: 0.002))
        mark.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.25, blue: 0.2, alpha: 1), roughness: 0.8)
        root.addChildNode(mark); return root
    }
    static func sundialExpandPedestal() -> SCNNode {
        let root = SCNNode(); root.name = "htSunPedestalGeo"
        let ped = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.9))
        ped.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        ped.position.y = 0.45; ped.castsShadow = true; root.addChildNode(ped); return root
    }
    static func sundialExpandRing() -> SCNNode {
        let root = SCNNode(); root.name = "htSunRingGeo"
        let ring = SCNNode(geometry: SCNTorus(ringRadius: 0.42, pipeRadius: 0.015))
        ring.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.6, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.45, metalness: 0.3)
        root.addChildNode(ring); return root
    }
    static func sundialExpandMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSunMoss-\(index)"
        let m = SCNNode(geometry: SCNBox(width: 0.12, height: 0.03, length: 0.1, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func sundialExpandBench(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSunBenchGeo"
        let seat = SCNNode(geometry: SCNBox(width: 0.8, height: 0.06, length: 0.35, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = material; seat.position.y = 0.4; seat.castsShadow = true; root.addChildNode(seat)
        for x: Float in [-0.3, 0.3] {
            let leg = softCapsule(radius: 0.03, height: 0.4, material: material)
            leg.position = SCNVector3(x, 0.2, 0); root.addChildNode(leg)
        }
        return root
    }
    static func sundialExpandFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSunFlower-\(index)"
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.05))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.75, blue: 0.25, alpha: 1), roughness: 0.85)
        bloom.position.y = 0.1; root.addChildNode(bloom); return root
    }
    static func sundialExpandCompass() -> SCNNode {
        let root = SCNNode(); root.name = "htSunCompassGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.02))
        c.geometry?.firstMaterial = Materials3D.satin(UIColor(red: 0.55, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.45, metalness: 0.3)
        root.addChildNode(c); return root
    }
    static func sundialExpandPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSunPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func sundialExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSunBaseGeo"
        let mat = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.03))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.35, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func sundialExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSunShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }


    static func picnicBasketBody(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicBasketGeo"
        let basket = SCNNode(geometry: SCNBox(width: 0.55, height: 0.35, length: 0.4, chamferRadius: 0.04))
        basket.geometry?.firstMaterial = material; basket.position.y = 0.175; basket.castsShadow = true; root.addChildNode(basket)
        return root
    }
    static func picnicBasketLid(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicLidGeo"
        let lid = SCNNode(geometry: SCNBox(width: 0.55, height: 0.05, length: 0.4, chamferRadius: 0.02))
        lid.geometry?.firstMaterial = material; lid.castsShadow = true; root.addChildNode(lid); return root
    }
    static func picnicBasketHandle(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicHandleGeo"
        let handle = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.02))
        handle.geometry?.firstMaterial = material; handle.eulerAngles.x = .pi / 2; root.addChildNode(handle); return root
    }
    static func picnicBasketCloth() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicClothGeo"
        let cloth = SCNNode(geometry: SCNBox(width: 0.45, height: 0.02, length: 0.35, chamferRadius: 0.01))
        cloth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.93)
        root.addChildNode(cloth); return root
    }
    static func picnicBasketFood(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicFood-\(index)"
        let food = SCNNode(geometry: SCNSphere(radius: 0.05))
        food.geometry?.firstMaterial = Materials3D.matte(
            [UIColor(red: 0.85, green: 0.55, blue: 0.3, alpha: 1),
             UIColor(red: 0.9, green: 0.85, blue: 0.6, alpha: 1),
             UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1)][index % 3], roughness: 0.85)
        root.addChildNode(food); return root
    }
    static func picnicBasketBottle() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicBottleGeo"
        let bottle = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.2))
        bottle.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 0.7), roughness: 0.3)
        bottle.position.y = 0.1; root.addChildNode(bottle); return root
    }
    static func picnicBasketPlate(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicPlate-\(index)"
        let plate = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.02))
        plate.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.88, blue: 0.85, alpha: 1), roughness: 0.7)
        root.addChildNode(plate); return root
    }
    static func picnicBasketBlanket() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicBlanketGeo"
        let blanket = SCNNode(geometry: SCNBox(width: 2.0, height: 0.03, length: 1.5, chamferRadius: 0.01))
        blanket.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.4, blue: 0.35, alpha: 1), roughness: 0.92)
        root.addChildNode(blanket); return root
    }
    static func picnicBasketAnt(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicAnt-\(index)"
        let ant = SCNNode(geometry: SCNSphere(radius: 0.015))
        ant.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.2, green: 0.15, blue: 0.1, alpha: 1), roughness: 0.85)
        root.addChildNode(ant); return root
    }
    static func picnicBasketPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func picnicBasketBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.2, height: 0.03, length: 1.8, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func picnicBasketShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPicnicShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.2); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func hammockCloth() -> SCNNode {
        let root = SCNNode(); root.name = "htHammClothGeo"
        let cloth = SCNNode(geometry: SCNBox(width: 1.6, height: 0.05, length: 0.7, chamferRadius: 0.02))
        cloth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.7, blue: 0.4, alpha: 1), roughness: 0.92)
        cloth.scale = SCNVector3(1, 1, 1); cloth.castsShadow = true; root.addChildNode(cloth); return root
    }
    static func hammockRope(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHammRope-\(index)"
        let rope = softCapsule(radius: 0.02, height: 1.0, material: Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.9))
        rope.eulerAngles.z = (index == 0 ? 0.5 : -0.5); root.addChildNode(rope); return root
    }
    static func hammockTree(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHammTree-\(index)"
        let trunk = softCapsule(radius: 0.1, height: 2.5, material: material)
        trunk.position.y = 1.25; trunk.castsShadow = true; root.addChildNode(trunk); return root
    }
    static func hammockPillow() -> SCNNode {
        let root = SCNNode(); root.name = "htHammPillowGeo"
        let pillow = SCNNode(geometry: SCNBox(width: 0.35, height: 0.1, length: 0.25, chamferRadius: 0.04))
        pillow.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.93)
        root.addChildNode(pillow); return root
    }
    static func hammockBook() -> SCNNode {
        let root = SCNNode(); root.name = "htHammBookGeo"
        let book = SCNNode(geometry: SCNBox(width: 0.15, height: 0.03, length: 0.2, chamferRadius: 0.008))
        book.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.9)
        root.addChildNode(book); return root
    }
    static func hammockHat() -> SCNNode {
        let root = SCNNode(); root.name = "htHammHatGeo"
        let brim = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.02))
        brim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        root.addChildNode(brim)
        let crown = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.1))
        crown.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        crown.position.y = 0.06; root.addChildNode(crown); return root
    }
    static func hammockStand(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htHammStandGeo"
        for x: Float in [-0.9, 0.9] {
            let leg = softCapsule(radius: 0.05, height: 1.8, material: material)
            leg.position = SCNVector3(x, 0.9, 0); leg.eulerAngles.z = x > 0 ? -0.3 : 0.3; root.addChildNode(leg)
        }
        return root
    }
    static func hammockDrink() -> SCNNode {
        let root = SCNNode(); root.name = "htHammDrinkGeo"
        let glass = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.12))
        glass.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.6, blue: 0.4, alpha: 0.6), roughness: 0.3)
        glass.position.y = 0.06; root.addChildNode(glass); return root
    }
    static func hammockShade() -> SCNNode {
        let root = SCNNode(); root.name = "htHammShadeGeo"
        let shade = SCNNode(geometry: SCNBox(width: 2.0, height: 0.04, length: 1.2, chamferRadius: 0.01))
        shade.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 0.5), roughness: 0.9)
        root.addChildNode(shade); return root
    }
    static func hammockPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHammPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func hammockBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHammBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 2.5, height: 0.03, length: 1.2, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func hammockShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHammShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.28), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func swingSetFrame(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingFrame-\(index)"
        for z: Float in [-0.4, 0.4] {
            let leg = softCapsule(radius: 0.05, height: 2.2, material: material)
            leg.position = SCNVector3(0, 1.1, z); leg.eulerAngles.x = z > 0 ? 0.2 : -0.2; root.addChildNode(leg)
        }
        return root
    }
    static func swingSetSeat(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingSeat-\(index)"
        let seat = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.2, chamferRadius: 0.01))
        seat.geometry?.firstMaterial = material; seat.castsShadow = true; root.addChildNode(seat); return root
    }
    static func swingSetChain(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingChain-\(index)"
        let chain = softCapsule(radius: 0.01, height: 1.4, material: Materials3D.satin(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45, metalness: 0.4))
        root.addChildNode(chain); return root
    }
    static func swingSetBeam(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingBeamGeo"
        let beam = softRailBar(length: 2.5, radius: 0.06, material: material)
        root.addChildNode(beam); return root
    }
    static func swingSetSlide() -> SCNNode {
        let root = SCNNode(); root.name = "htSwingSlideGeo"
        let slide = SCNNode(geometry: SCNBox(width: 0.5, height: 0.05, length: 1.5, chamferRadius: 0.02))
        slide.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.7)
        slide.castsShadow = true; root.addChildNode(slide); return root
    }
    static func swingSetLadder(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingLadderGeo"
        for x: Float in [-0.15, 0.15] {
            let rail = softCapsule(radius: 0.025, height: 1.2, material: material)
            rail.position = SCNVector3(x, 0.6, 0); root.addChildNode(rail)
        }
        for i in 0..<4 {
            let rung = softRailBar(length: 0.35, radius: 0.015, material: material)
            rung.position.y = 0.2 + Float(i) * 0.25; root.addChildNode(rung)
        }
        return root
    }
    static func swingSetSand() -> SCNNode {
        let root = SCNNode(); root.name = "htSwingSandGeo"
        let sand = SCNNode(geometry: SCNBox(width: 3.0, height: 0.04, length: 2.0, chamferRadius: 0.02))
        sand.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.5, alpha: 1), roughness: 0.95)
        root.addChildNode(sand); return root
    }
    static func swingSetToy() -> SCNNode {
        let root = SCNNode(); root.name = "htSwingToyGeo"
        let ball = SCNNode(geometry: SCNSphere(radius: 0.08))
        ball.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.8, alpha: 1), roughness: 0.7)
        root.addChildNode(ball); return root
    }
    static func swingSetFence(index: Int = 0, material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingFence-\(index)"
        let post = softCapsule(radius: 0.03, height: 0.6, material: material)
        post.position.y = 0.3; root.addChildNode(post)
        let rail = softRailBar(length: 0.7, radius: 0.02, material: material)
        rail.position.y = 0.4; root.addChildNode(rail); return root
    }
    static func swingSetPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSwingPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func swingSetBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSwingBaseGeo"
        let mat = SCNNode(geometry: SCNBox(width: 3.5, height: 0.03, length: 2.2, chamferRadius: 0.01))
        mat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.96)
        mat.position.y = 0.015; root.addChildNode(mat); return root
    }
    static func swingSetShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSwingShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(2.2, 1, 1.5); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func steppingStonesStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepStone-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.4 + Float(index % 2) * 0.1, height: 0.1, length: 0.35, chamferRadius: 0.04))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func steppingStonesMoss(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepMoss-\(index)"
        let m = SCNNode(geometry: SCNBox(width: 0.15, height: 0.02, length: 0.12, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func steppingStonesRipple(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepRipple-\(index)"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.15 + Float(index) * 0.05, pipeRadius: 0.01))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.7, blue: 0.8, alpha: 0.35), roughness: 0.25)
        root.addChildNode(r); return root
    }
    static func steppingStonesFern(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepFern-\(index)"
        let blade = taperedBlade(width: 0.06, height: 0.3, material: Materials3D.matte(UIColor(red: 0.3, green: 0.5, blue: 0.3, alpha: 1), roughness: 0.9), curve: 0.15)
        root.addChildNode(blade); return root
    }
    static func steppingStonesLily(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepLily-\(index)"
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.02))
        pad.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(pad)
        let bloom = SCNNode(geometry: SCNSphere(radius: 0.03))
        bloom.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.9, blue: 0.85, alpha: 1), roughness: 0.7)
        bloom.position.y = 0.04; root.addChildNode(bloom); return root
    }
    static func steppingStonesFrog() -> SCNNode {
        let root = SCNNode(); root.name = "htStepFrogGeo"
        let body = SCNNode(geometry: SCNSphere(radius: 0.05))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.6, blue: 0.3, alpha: 1), roughness: 0.8)
        body.scale = SCNVector3(1.2, 0.8, 1.0); root.addChildNode(body); return root
    }
    static func steppingStonesBank() -> SCNNode {
        let root = SCNNode(); root.name = "htStepBankGeo"
        let bank = SCNNode(geometry: SCNBox(width: 3.5, height: 0.12, length: 0.5, chamferRadius: 0.03))
        bank.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.95)
        bank.position.y = 0.06; root.addChildNode(bank); return root
    }
    static func steppingStonesBridge(material: SCNMaterial = Materials3D.wood()) -> SCNNode {
        let root = SCNNode(); root.name = "htStepBridgeGeo"
        let plank = SCNNode(geometry: SCNBox(width: 0.8, height: 0.06, length: 0.4, chamferRadius: 0.015))
        plank.geometry?.firstMaterial = material; plank.castsShadow = true; root.addChildNode(plank); return root
    }
    static func steppingStonesLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htStepLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.15, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.8)
        body.castsShadow = true; root.addChildNode(body); return root
    }
    static func steppingStonesPath(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStepPath-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.04, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func steppingStonesBase() -> SCNNode {
        let root = SCNNode(); root.name = "htStepBaseGeo"
        let water = SCNNode(geometry: SCNBox(width: 3.5, height: 0.04, length: 1.2, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.65, alpha: 0.45), roughness: 0.2)
        water.position.y = 0.02; root.addChildNode(water); return root
    }
    static func steppingStonesShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htStepShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.4, blue: 0.32, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(2.5, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - CampfireRing / CanvasTent / FishingRod / BoatDockExpand (HT densify)

    static func campfireRingStone(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCampRingStone-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.22, height: 0.12, length: 0.18, chamferRadius: 0.04))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func campfireLog(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCampLog-\(index)"
        let log = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.55))
        log.eulerAngles.z = .pi / 2
        log.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        log.castsShadow = true; root.addChildNode(log); return root
    }
    static func campfireFlame() -> SCNNode {
        let root = SCNNode(); root.name = "htCampFlameGeo"
        let f = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.12, height: 0.35))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.55, blue: 0.2, alpha: 0.85), roughness: 0.4)
        f.castsShadow = false; root.addChildNode(f); return root
    }
    static func campfireEmber() -> SCNNode {
        let root = SCNNode(); root.name = "htCampEmberGeo"
        let e = SCNNode(geometry: SCNSphere(radius: 0.04))
        e.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.12, alpha: 1), roughness: 0.5)
        root.addChildNode(e); return root
    }
    static func campfireGrill() -> SCNNode {
        let root = SCNNode(); root.name = "htCampGrillGeo"
        let g = SCNNode(geometry: SCNCylinder(radius: 0.28, height: 0.02))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.35, blue: 0.38, alpha: 1), roughness: 0.55)
        g.castsShadow = true; root.addChildNode(g); return root
    }
    static func campfirePoker() -> SCNNode {
        let root = SCNNode(); root.name = "htCampPokerGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 0.7))
        p.eulerAngles.z = 0.9
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.45)
        root.addChildNode(p); return root
    }
    static func campfireStool(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCampStool-\(index)"
        let top = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.05))
        top.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        top.position.y = 0.22; top.castsShadow = true; root.addChildNode(top)
        let leg = SCNNode(geometry: SCNCylinder(radius: 0.025, height: 0.22))
        leg.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.85)
        leg.position.y = 0.11; root.addChildNode(leg); return root
    }
    static func campfireAsh() -> SCNNode {
        let root = SCNNode(); root.name = "htCampAshGeo"
        let a = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.02))
        a.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.42, blue: 0.4, alpha: 1), roughness: 0.95)
        root.addChildNode(a); return root
    }
    static func campfireKindling() -> SCNNode {
        let root = SCNNode(); root.name = "htCampKindlingGeo"
        for i in 0..<4 {
            let k = SCNNode(geometry: SCNBox(width: 0.04, height: 0.03, length: 0.25, chamferRadius: 0.005))
            k.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.22, alpha: 1), roughness: 0.88)
            k.position = SCNVector3(Float(i) * 0.05 - 0.08, 0.02, Float(i % 2) * 0.04)
            k.eulerAngles.y = Float(i) * 0.4; root.addChildNode(k)
        }
        return root
    }
    static func campfireSpark() -> SCNNode {
        let root = SCNNode(); root.name = "htCampSparkGeo"
        let s = SCNNode(geometry: SCNSphere(radius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 1.0, green: 0.85, blue: 0.4, alpha: 0.9), roughness: 0.3)
        root.addChildNode(s); return root
    }
    static func campfireBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCampBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.03))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func campfireShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCampShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.25), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func canvasTentBody() -> SCNNode {
        let root = SCNNode(); root.name = "htTentBodyGeo"
        let cloth = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.9, height: 1.1))
        cloth.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.72, green: 0.68, blue: 0.55, alpha: 1), roughness: 0.82)
        cloth.castsShadow = true; root.addChildNode(cloth); return root
    }
    static func canvasTentPole() -> SCNNode {
        let root = SCNNode(); root.name = "htTentPoleGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 1.2))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.32, blue: 0.2, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func canvasTentFlap() -> SCNNode {
        let root = SCNNode(); root.name = "htTentFlapGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.45, height: 0.7, length: 0.02, chamferRadius: 0.01))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.68, green: 0.62, blue: 0.48, alpha: 1), roughness: 0.85)
        f.castsShadow = true; root.addChildNode(f); return root
    }
    static func canvasTentGuy(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTentGuy-\(index)"
        let r = SCNNode(geometry: SCNCylinder(radius: 0.008, height: 0.85))
        r.eulerAngles.z = 0.75
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.7)
        root.addChildNode(r); return root
    }
    static func canvasTentPeg(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTentPeg-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.04, height: 0.08, length: 0.04, chamferRadius: 0.005))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.35, alpha: 1), roughness: 0.6)
        root.addChildNode(p); return root
    }
    static func canvasTentBedroll() -> SCNNode {
        let root = SCNNode(); root.name = "htTentBedrollGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.55))
        b.eulerAngles.z = .pi / 2
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.75)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func canvasTentLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htTentLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.1, chamferRadius: 0.015))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        body.castsShadow = true; root.addChildNode(body); return root
    }
    static func canvasTentMat() -> SCNNode {
        let root = SCNNode(); root.name = "htTentMatGeo"
        let m = SCNNode(geometry: SCNBox(width: 1.2, height: 0.02, length: 0.8, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.9)
        root.addChildNode(m); return root
    }
    static func canvasTentFlag() -> SCNNode {
        let root = SCNNode(); root.name = "htTentFlagGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.25, height: 0.15, length: 0.01, chamferRadius: 0.002))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.7, blue: 0.45, alpha: 1), roughness: 0.7)
        root.addChildNode(f); return root
    }
    static func canvasTentBag() -> SCNNode {
        let root = SCNNode(); root.name = "htTentBagGeo"
        let b = SCNNode(geometry: SCNBox(width: 0.2, height: 0.15, length: 0.25, chamferRadius: 0.02))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func canvasTentBase() -> SCNNode {
        let root = SCNNode(); root.name = "htTentBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.48, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func canvasTentShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htTentShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.95, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func fishingRodBlank() -> SCNNode {
        let root = SCNNode(); root.name = "htFishRodBlankGeo"
        let r = SCNNode(geometry: SCNCylinder(radius: 0.012, height: 1.4))
        r.eulerAngles.z = 0.35
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.55)
        r.castsShadow = true; root.addChildNode(r); return root
    }
    static func fishingRodReel() -> SCNNode {
        let root = SCNNode(); root.name = "htFishReelGeo"
        let reel = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 0.04))
        reel.eulerAngles.x = .pi / 2
        reel.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.4)
        root.addChildNode(reel); return root
    }
    static func fishingRodLine() -> SCNNode {
        let root = SCNNode(); root.name = "htFishLineGeo"
        let line = SCNNode(geometry: SCNCylinder(radius: 0.003, height: 0.9))
        line.eulerAngles.z = 0.2
        line.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.75, blue: 0.78, alpha: 0.8), roughness: 0.3)
        root.addChildNode(line); return root
    }
    static func fishingRodHook() -> SCNNode {
        let root = SCNNode(); root.name = "htFishHookGeo"
        let h = SCNNode(geometry: SCNTorus(ringRadius: 0.025, pipeRadius: 0.005))
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.6, blue: 0.65, alpha: 1), roughness: 0.35)
        root.addChildNode(h); return root
    }
    static func fishingRodRack() -> SCNNode {
        let root = SCNNode(); root.name = "htFishRackGeo"
        let post = SCNNode(geometry: SCNBox(width: 0.08, height: 0.7, length: 0.08, chamferRadius: 0.01))
        post.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        post.castsShadow = true; root.addChildNode(post); return root
    }
    static func fishingRodBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htFishBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.14, height: 0.25))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.5, alpha: 1), roughness: 0.6)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func fishingRodBait() -> SCNNode {
        let root = SCNNode(); root.name = "htFishBaitGeo"
        let bait = SCNNode(geometry: SCNBox(width: 0.12, height: 0.06, length: 0.08, chamferRadius: 0.01))
        bait.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.2, alpha: 1), roughness: 0.8)
        root.addChildNode(bait); return root
    }
    static func fishingRodNet() -> SCNNode {
        let root = SCNNode(); root.name = "htFishNetGeo"
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.012))
        rim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.7)
        rim.castsShadow = true; root.addChildNode(rim); return root
    }
    static func fishingRodTackle() -> SCNNode {
        let root = SCNNode(); root.name = "htFishTackleGeo"
        let box = SCNNode(geometry: SCNBox(width: 0.28, height: 0.1, length: 0.18, chamferRadius: 0.015))
        box.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.65)
        box.castsShadow = true; root.addChildNode(box); return root
    }
    static func fishingRodFloat() -> SCNNode {
        let root = SCNNode(); root.name = "htFishFloatGeo"
        let f = SCNNode(geometry: SCNSphere(radius: 0.035))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.25, alpha: 1), roughness: 0.45)
        root.addChildNode(f); return root
    }
    static func fishingRodBase() -> SCNNode {
        let root = SCNNode(); root.name = "htFishBaseGeo"
        let plank = SCNNode(geometry: SCNBox(width: 1.0, height: 0.04, length: 0.45, chamferRadius: 0.01))
        plank.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.88, map: TextureFactory3D.crateWood)
        root.addChildNode(plank); return root
    }
    static func fishingRodShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htFishShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.45, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func boatDockPlank(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDockPlank-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.35, height: 0.06, length: 1.8, chamferRadius: 0.01))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func boatDockPiling(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htDockPiling-\(index)"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.9))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.9, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func boatDockCleat() -> SCNNode {
        let root = SCNNode(); root.name = "htDockCleatGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.14, height: 0.05, length: 0.06, chamferRadius: 0.01))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.4)
        root.addChildNode(c); return root
    }
    static func boatDockRope() -> SCNNode {
        let root = SCNNode(); root.name = "htDockRopeGeo"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.08, pipeRadius: 0.015))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.75)
        root.addChildNode(r); return root
    }
    static func boatDockLadder() -> SCNNode {
        let root = SCNNode(); root.name = "htDockLadderGeo"
        let side = SCNNode(geometry: SCNBox(width: 0.04, height: 0.7, length: 0.04, chamferRadius: 0.005))
        side.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.8)
        side.castsShadow = true; root.addChildNode(side)
        let side2 = side.clone(); side2.position.x = 0.28; root.addChildNode(side2)
        for i in 0..<3 {
            let rung = SCNNode(geometry: SCNBox(width: 0.3, height: 0.03, length: 0.04, chamferRadius: 0.005))
            rung.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.38, blue: 0.26, alpha: 1), roughness: 0.8)
            rung.position = SCNVector3(0.14, Float(i) * 0.2 - 0.2, 0)
            root.addChildNode(rung)
        }
        return root
    }
    static func boatDockCrate() -> SCNNode {
        let root = SCNNode(); root.name = "htDockCrateGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.35, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func boatDockBarrel() -> SCNNode {
        let root = SCNNode(); root.name = "htDockBarrelGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.4))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func boatDockLamp() -> SCNNode {
        let root = SCNNode(); root.name = "htDockLampGeo"
        let post = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.55))
        post.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.5)
        post.castsShadow = true; root.addChildNode(post)
        let lamp = SCNNode(geometry: SCNSphere(radius: 0.07))
        lamp.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.88, blue: 0.6, alpha: 0.9), roughness: 0.3)
        lamp.position.y = 0.32; root.addChildNode(lamp); return root
    }
    static func boatDockSkiff() -> SCNNode {
        let root = SCNNode(); root.name = "htDockSkiffGeo"
        let hull = SCNNode(geometry: SCNBox(width: 0.7, height: 0.2, length: 1.6, chamferRadius: 0.08))
        hull.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.48, blue: 0.38, alpha: 1), roughness: 0.75)
        hull.castsShadow = true; root.addChildNode(hull); return root
    }
    static func boatDockOar() -> SCNNode {
        let root = SCNNode(); root.name = "htDockOarGeo"
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 1.0))
        shaft.eulerAngles.z = 0.5
        shaft.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(shaft)
        let blade = SCNNode(geometry: SCNBox(width: 0.12, height: 0.02, length: 0.25, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.7)
        blade.position = SCNVector3(0.15, -0.4, 0); root.addChildNode(blade); return root
    }
    static func boatDockBase() -> SCNNode {
        let root = SCNNode(); root.name = "htDockBaseGeo"
        let water = SCNNode(geometry: SCNBox(width: 3.5, height: 0.04, length: 2.2, chamferRadius: 0.02))
        water.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.7, alpha: 0.5), roughness: 0.2)
        water.position.y = -0.15; root.addChildNode(water); return root
    }
    static func boatDockShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htDockShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.35, blue: 0.4, alpha: 0.25), roughness: 0.98)
        d.scale = SCNVector3(2.2, 1, 1.4); d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - ArborArch / MarketAwning / CattailReed / PlayhouseExpand (HT densify)

    static func arborArchPost(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArborPost-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.1, height: 1.6, length: 0.1, chamferRadius: 0.015))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func arborArchBeam() -> SCNNode {
        let root = SCNNode(); root.name = "htArborBeamGeo"
        let b = SCNNode(geometry: SCNBox(width: 1.4, height: 0.1, length: 0.12, chamferRadius: 0.015))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func arborArchLattice(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArborLattice-\(index)"
        let l = SCNNode(geometry: SCNBox(width: 0.04, height: 1.2, length: 0.04, chamferRadius: 0.005))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.3, alpha: 1), roughness: 0.8)
        root.addChildNode(l); return root
    }
    static func arborArchVine(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArborVine-\(index)"
        let v = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.9))
        v.eulerAngles.z = 0.4
        v.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(v); return root
    }
    static func arborArchBloom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArborBloom-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.05))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.6)
        root.addChildNode(f); return root
    }
    static func arborArchBench() -> SCNNode {
        let root = SCNNode(); root.name = "htArborBenchGeo"
        let seat = SCNNode(geometry: SCNBox(width: 0.9, height: 0.08, length: 0.35, chamferRadius: 0.015))
        seat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.26, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        seat.position.y = 0.35; seat.castsShadow = true; root.addChildNode(seat); return root
    }
    static func arborArchPath() -> SCNNode {
        let root = SCNNode(); root.name = "htArborPathGeo"
        let path = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 2.0, chamferRadius: 0.01))
        path.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(path); return root
    }
    static func arborArchLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htArborLanternGeo"
        let body = SCNNode(geometry: SCNBox(width: 0.12, height: 0.16, length: 0.12, chamferRadius: 0.02))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.5)
        body.castsShadow = true; root.addChildNode(body); return root
    }
    static func arborArchPot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htArborPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.terracottaPot)
        pot.castsShadow = true; root.addChildNode(pot); return root
    }
    static func arborArchRibbon() -> SCNNode {
        let root = SCNNode(); root.name = "htArborRibbonGeo"
        let r = SCNNode(geometry: SCNBox(width: 0.5, height: 0.06, length: 0.02, chamferRadius: 0.005))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.55, blue: 0.75, alpha: 1), roughness: 0.65)
        root.addChildNode(r); return root
    }
    static func arborArchBase() -> SCNNode {
        let root = SCNNode(); root.name = "htArborBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func arborArchShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htArborShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.85, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.4, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func marketAwningCanopy() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningCanopyGeo"
        let c = SCNNode(geometry: SCNBox(width: 2.0, height: 0.06, length: 1.4, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.45, blue: 0.35, alpha: 1), roughness: 0.7, map: TextureFactory3D.awningStripe)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func marketAwningPole(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htAwningPole-\(index)"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 1.5))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func marketAwningCounter() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningCounterGeo"
        let c = SCNNode(geometry: SCNBox(width: 1.8, height: 0.7, length: 0.5, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.3, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func marketAwningCrate(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htAwningCrate-\(index)"
        let c = SCNNode(geometry: SCNBox(width: 0.3, height: 0.25, length: 0.3, chamferRadius: 0.015))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.58, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func marketAwningProduce(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htAwningProduce-\(index)"
        let colors: [(CGFloat, CGFloat, CGFloat)] = [(0.9,0.35,0.25),(0.95,0.7,0.25),(0.4,0.7,0.35),(0.85,0.55,0.2)]
        let c = colors[index % colors.count]
        let fruit = SCNNode(geometry: SCNSphere(radius: 0.06))
        fruit.geometry?.firstMaterial = Materials3D.matte(UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1), roughness: 0.55)
        root.addChildNode(fruit); return root
    }
    static func marketAwningSign() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningSignGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.7, height: 0.25, length: 0.04, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func marketAwningBasket() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningBasketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.2))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.5, blue: 0.32, alpha: 1), roughness: 0.85, map: TextureFactory3D.basketWeave)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func marketAwningScale() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningScaleGeo"
        let base = SCNNode(geometry: SCNCylinder(radius: 0.08, height: 0.05))
        base.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.4)
        root.addChildNode(base)
        let arm = SCNNode(geometry: SCNBox(width: 0.35, height: 0.02, length: 0.04, chamferRadius: 0.005))
        arm.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.4)
        arm.position.y = 0.12; root.addChildNode(arm); return root
    }
    static func marketAwningCloth() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningClothGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.6, height: 0.02, length: 0.4, chamferRadius: 0.005))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.7, blue: 0.55, alpha: 1), roughness: 0.8)
        root.addChildNode(c); return root
    }
    static func marketAwningLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.1, chamferRadius: 0.015))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func marketAwningBase() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningBaseGeo"
        let cobble = SCNNode(geometry: SCNBox(width: 2.4, height: 0.03, length: 1.8, chamferRadius: 0.01))
        cobble.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.9, map: TextureFactory3D.cobbleStone)
        root.addChildNode(cobble); return root
    }
    static func marketAwningShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htAwningShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 1.4); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func cattailReedStem(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCattailStem-\(index)"
        let s = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.9 + CGFloat(index % 3) * 0.1))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.85)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func cattailReedHead(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCattailHead-\(index)"
        let h = SCNNode(geometry: SCNCylinder(radius: 0.035, height: 0.18))
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.3, blue: 0.15, alpha: 1), roughness: 0.9)
        root.addChildNode(h); return root
    }
    static func cattailReedLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCattailLeaf-\(index)"
        let l = SCNNode(geometry: SCNBox(width: 0.08, height: 0.5, length: 0.015, chamferRadius: 0.005))
        l.eulerAngles.z = 0.3
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.32, alpha: 1), roughness: 0.85)
        root.addChildNode(l); return root
    }
    static func cattailReedWater() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailWaterGeo"
        let w = SCNNode(geometry: SCNBox(width: 2.5, height: 0.04, length: 1.2, chamferRadius: 0.02))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.68, alpha: 0.5), roughness: 0.2)
        root.addChildNode(w); return root
    }
    static func cattailReedMud() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailMudGeo"
        let m = SCNNode(geometry: SCNBox(width: 2.6, height: 0.05, length: 0.5, chamferRadius: 0.02))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.95, map: TextureFactory3D.gardenSoil)
        root.addChildNode(m); return root
    }
    static func cattailReedFrog() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailFrogGeo"
        let f = SCNNode(geometry: SCNSphere(radius: 0.04))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.65, blue: 0.3, alpha: 1), roughness: 0.5)
        root.addChildNode(f); return root
    }
    static func cattailReedDragonfly() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailDragonflyGeo"
        let body = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.08))
        body.eulerAngles.z = .pi / 2
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.4)
        root.addChildNode(body); return root
    }
    static func cattailReedLily() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailLilyGeo"
        let pad = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.02))
        pad.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.8, map: TextureFactory3D.lilyPad)
        root.addChildNode(pad); return root
    }
    static func cattailReedRock(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCattailRock-\(index)"
        let r = SCNNode(geometry: SCNSphere(radius: 0.08))
        r.scale = SCNVector3(1.2, 0.6, 1.0)
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1), roughness: 0.92)
        root.addChildNode(r); return root
    }
    static func cattailReedSeed() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailSeedGeo"
        let s = SCNNode(geometry: SCNSphere(radius: 0.02))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.8, blue: 0.7, alpha: 0.8), roughness: 0.7)
        root.addChildNode(s); return root
    }
    static func cattailReedBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailBaseGeo"
        let bank = SCNNode(geometry: SCNBox(width: 2.8, height: 0.08, length: 1.6, chamferRadius: 0.02))
        bank.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.48, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(bank); return root
    }
    static func cattailReedShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCattailShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.35, blue: 0.4, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(2.0, 1, 1.2); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func playhouseWall(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPlayWall-\(index)"
        let w = SCNNode(geometry: SCNBox(width: 1.0, height: 0.9, length: 0.06, chamferRadius: 0.01))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        w.castsShadow = true; root.addChildNode(w); return root
    }
    static func playhouseRoof() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayRoofGeo"
        let r = SCNNode(geometry: SCNBox(width: 1.2, height: 0.08, length: 1.2, chamferRadius: 0.015))
        r.eulerAngles.x = 0.25
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.75, map: TextureFactory3D.shingles)
        r.castsShadow = true; root.addChildNode(r); return root
    }
    static func playhouseDoor() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayDoorGeo"
        let d = SCNNode(geometry: SCNBox(width: 0.35, height: 0.55, length: 0.04, chamferRadius: 0.01))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.8)
        d.castsShadow = true; root.addChildNode(d); return root
    }
    static func playhouseWindow() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayWindowGeo"
        let w = SCNNode(geometry: SCNBox(width: 0.25, height: 0.25, length: 0.03, chamferRadius: 0.01))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.85, blue: 0.95, alpha: 0.7), roughness: 0.3, map: TextureFactory3D.greenhouseGlass)
        root.addChildNode(w); return root
    }
    static func playhouseChimney() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayChimneyGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.15, height: 0.3, length: 0.15, chamferRadius: 0.01))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.35, blue: 0.28, alpha: 1), roughness: 0.85)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func playhouseSteps() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayStepsGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.1, length: 0.25, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.85)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func playhouseMailbox() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayMailboxGeo"
        let m = SCNNode(geometry: SCNBox(width: 0.12, height: 0.1, length: 0.2, chamferRadius: 0.015))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.45, blue: 0.65, alpha: 1), roughness: 0.5)
        root.addChildNode(m); return root
    }
    static func playhouseFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPlayFlower-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.04))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.6, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func playhouseToy() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayToyGeo"
        let t = SCNNode(geometry: SCNBox(width: 0.15, height: 0.1, length: 0.2, chamferRadius: 0.02))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.75, alpha: 1), roughness: 0.6)
        t.castsShadow = true; root.addChildNode(t); return root
    }
    static func playhouseFlag() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayFlagGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.01, chamferRadius: 0.002))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.7, blue: 0.45, alpha: 1), roughness: 0.7, map: TextureFactory3D.flagFabric)
        root.addChildNode(f); return root
    }
    static func playhouseBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayBaseGeo"
        let floor = SCNNode(geometry: SCNBox(width: 1.3, height: 0.05, length: 1.3, chamferRadius: 0.01))
        floor.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.42, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(floor); return root
    }
    static func playhouseShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPlayShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.75, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - Seesaw / GardenPlanter / BannerBunting / PergolaExpand (HT densify)

    static func seesawPlank() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawPlankGeo"
        let p = SCNNode(geometry: SCNBox(width: 2.2, height: 0.08, length: 0.28, chamferRadius: 0.02))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func seesawFulcrum() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawFulcrumGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.25, height: 0.35, length: 0.35, chamferRadius: 0.02))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        f.castsShadow = true; root.addChildNode(f); return root
    }
    static func seesawHandle(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawHandle-\(index)"
        let h = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.25))
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.45)
        root.addChildNode(h); return root
    }
    static func seesawSeat(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawSeat-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.05, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.7)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func seesawFoot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawFoot-\(index)"
        let f = SCNNode(geometry: SCNBox(width: 0.4, height: 0.06, length: 0.15, chamferRadius: 0.01))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85)
        root.addChildNode(f); return root
    }
    static func seesawBolt() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawBoltGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.12))
        b.eulerAngles.x = .pi / 2
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.35)
        root.addChildNode(b); return root
    }
    static func seesawGrass() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawGrassGeo"
        let g = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.02))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.32, alpha: 1), roughness: 0.95, map: TextureFactory3D.dryTurfTint)
        root.addChildNode(g); return root
    }
    static func seesawToy() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawToyGeo"
        let t = SCNNode(geometry: SCNSphere(radius: 0.06))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.55, blue: 0.2, alpha: 1), roughness: 0.5)
        root.addChildNode(t); return root
    }
    static func seesawSign() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawSignGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.2, length: 0.03, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(s); return root
    }
    static func seesawPost() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawPostGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.7))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.85)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func seesawBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.48, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func seesawShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSeesawShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(2.2, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func gardenPlanterBox() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterBoxGeo"
        let b = SCNNode(geometry: SCNBox(width: 1.2, height: 0.45, length: 0.55, chamferRadius: 0.025))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func gardenPlanterSoil() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterSoilGeo"
        let s = SCNNode(geometry: SCNBox(width: 1.1, height: 0.08, length: 0.45, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.95, map: TextureFactory3D.gardenSoil)
        root.addChildNode(s); return root
    }
    static func gardenPlanterFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterFlower-\(index)"
        let colors: [(CGFloat, CGFloat, CGFloat)] = [(0.9,0.4,0.5),(0.95,0.75,0.3),(0.6,0.4,0.75),(0.95,0.55,0.25)]
        let c = colors[index % colors.count]
        let f = SCNNode(geometry: SCNSphere(radius: 0.05))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func gardenPlanterStem(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterStem-\(index)"
        let s = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.25))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.85)
        root.addChildNode(s); return root
    }
    static func gardenPlanterLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterLeaf-\(index)"
        let l = SCNNode(geometry: SCNBox(width: 0.08, height: 0.02, length: 0.12, chamferRadius: 0.005))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.6, blue: 0.35, alpha: 1), roughness: 0.8)
        root.addChildNode(l); return root
    }
    static func gardenPlanterLabel() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterLabelGeo"
        let lab = SCNNode(geometry: SCNBox(width: 0.2, height: 0.12, length: 0.02, chamferRadius: 0.005))
        lab.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(lab); return root
    }
    static func gardenPlanterWaterCan() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterCanGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.22))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.55)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func gardenPlanterTrowel() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterTrowelGeo"
        let h = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.25))
        h.eulerAngles.z = 0.6
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(h); return root
    }
    static func gardenPlanterMulch() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterMulchGeo"
        let m = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.2, chamferRadius: 0.01))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func gardenPlanterBee() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterBeeGeo"
        let b = SCNNode(geometry: SCNSphere(radius: 0.025))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.2, alpha: 1), roughness: 0.45)
        root.addChildNode(b); return root
    }
    static func gardenPlanterBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 0.85, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func gardenPlanterShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPlanterShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.65, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func bannerBuntingPole(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingPole-\(index)"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 2.0))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func bannerBuntingString() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingStringGeo"
        let s = SCNNode(geometry: SCNCylinder(radius: 0.008, height: 3.2))
        s.eulerAngles.z = .pi / 2
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.7)
        root.addChildNode(s); return root
    }
    static func bannerBuntingFlag(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingFlag-\(index)"
        let colors: [(CGFloat, CGFloat, CGFloat)] = [(0.85,0.35,0.3),(0.95,0.75,0.25),(0.4,0.65,0.85),(0.5,0.75,0.4),(0.75,0.45,0.7)]
        let c = colors[index % colors.count]
        let f = SCNNode(geometry: SCNBox(width: 0.22, height: 0.28, length: 0.015, chamferRadius: 0.005))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1), roughness: 0.7, map: TextureFactory3D.flagFabric)
        root.addChildNode(f); return root
    }
    static func bannerBuntingRibbon() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingRibbonGeo"
        let r = SCNNode(geometry: SCNBox(width: 0.4, height: 0.05, length: 0.02, chamferRadius: 0.005))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.8, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.65)
        root.addChildNode(r); return root
    }
    static func bannerBuntingBow() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingBowGeo"
        let b = SCNNode(geometry: SCNSphere(radius: 0.06))
        b.scale = SCNVector3(1.4, 0.7, 0.5)
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.3, blue: 0.35, alpha: 1), roughness: 0.6)
        root.addChildNode(b); return root
    }
    static func bannerBuntingStake() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingStakeGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.06, height: 0.3, length: 0.06, chamferRadius: 0.005))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.38, blue: 0.35, alpha: 1), roughness: 0.6)
        root.addChildNode(s); return root
    }
    static func bannerBuntingLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.1, chamferRadius: 0.015))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func bannerBuntingConfetti(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingConfetti-\(index)"
        let c = SCNNode(geometry: SCNBox(width: 0.04, height: 0.04, length: 0.01, chamferRadius: 0.002))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.6, blue: 0.3, alpha: 1), roughness: 0.5)
        root.addChildNode(c); return root
    }
    static func bannerBuntingBase() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingBaseGeo"
        let dirt = SCNNode(geometry: SCNBox(width: 3.5, height: 0.03, length: 0.8, chamferRadius: 0.01))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func bannerBuntingShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.2), roughness: 0.98)
        d.scale = SCNVector3(3.0, 1, 0.8); d.castsShadow = false; root.addChildNode(d); return root
    }
    static func bannerBuntingBall() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingBallGeo"
        let b = SCNNode(geometry: SCNSphere(radius: 0.08))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.85, blue: 0.4, alpha: 1), roughness: 0.4)
        root.addChildNode(b); return root
    }
    static func bannerBuntingWreath() -> SCNNode {
        let root = SCNNode(); root.name = "htBuntingWreathGeo"
        let w = SCNNode(geometry: SCNTorus(ringRadius: 0.12, pipeRadius: 0.03))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.8)
        root.addChildNode(w); return root
    }

    static func pergolaExpandPost(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaPost-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.12, height: 2.0, length: 0.12, chamferRadius: 0.015))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func pergolaExpandBeam(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaBeam-\(index)"
        let b = SCNNode(geometry: SCNBox(width: 2.4, height: 0.1, length: 0.1, chamferRadius: 0.015))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.26, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func pergolaExpandRafter(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaRafter-\(index)"
        let r = SCNNode(geometry: SCNBox(width: 0.08, height: 0.08, length: 1.8, chamferRadius: 0.01))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.3, alpha: 1), roughness: 0.85)
        root.addChildNode(r); return root
    }
    static func pergolaExpandVine(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaVine-\(index)"
        let v = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.2))
        v.eulerAngles.z = 0.35
        v.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(v); return root
    }
    static func pergolaExpandBloom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaBloom-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.045))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.65, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func pergolaExpandTable() -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaTableGeo"
        let top = SCNNode(geometry: SCNBox(width: 1.0, height: 0.06, length: 0.6, chamferRadius: 0.015))
        top.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.3, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        top.position.y = 0.55; top.castsShadow = true; root.addChildNode(top); return root
    }
    static func pergolaExpandChair(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaChair-\(index)"
        let seat = SCNNode(geometry: SCNBox(width: 0.35, height: 0.05, length: 0.35, chamferRadius: 0.01))
        seat.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.26, alpha: 1), roughness: 0.8)
        seat.position.y = 0.35; seat.castsShadow = true; root.addChildNode(seat); return root
    }
    static func pergolaExpandLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.12, height: 0.16, length: 0.12, chamferRadius: 0.02))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func pergolaExpandRug() -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaRugGeo"
        let r = SCNNode(geometry: SCNBox(width: 1.4, height: 0.02, length: 1.0, chamferRadius: 0.01))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.65, green: 0.45, blue: 0.35, alpha: 1), roughness: 0.85)
        root.addChildNode(r); return root
    }
    static func pergolaExpandPot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.22))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.terracottaPot)
        pot.castsShadow = true; root.addChildNode(pot); return root
    }
    static func pergolaExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaBaseGeo"
        let patio = SCNNode(geometry: SCNBox(width: 2.8, height: 0.04, length: 2.2, chamferRadius: 0.015))
        patio.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(patio); return root
    }
    static func pergolaExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPergolaShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 1.3); d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - OwlNest / TreeHouseExpand / Maypole / Sandbox (HT densify)

    static func owlNestBowl() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlNestBowlGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.12))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.9, map: TextureFactory3D.mossBark)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func owlNestTwig(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOwlTwig-\(index)"
        let t = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.35))
        t.eulerAngles.z = 0.8
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.85)
        root.addChildNode(t); return root
    }
    static func owlNestOwl() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlBodyGeo"
        let body = SCNNode(geometry: SCNSphere(radius: 0.12))
        body.scale = SCNVector3(1, 1.2, 1)
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.75)
        body.castsShadow = true; root.addChildNode(body); return root
    }
    static func owlNestEye(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOwlEye-\(index)"
        let e = SCNNode(geometry: SCNSphere(radius: 0.025))
        e.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.9, blue: 0.5, alpha: 1), roughness: 0.35)
        root.addChildNode(e); return root
    }
    static func owlNestBranch() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlBranchGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.9))
        b.eulerAngles.z = .pi / 2
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.85, map: TextureFactory3D.mossBark)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func owlNestFeather(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOwlFeather-\(index)"
        let f = SCNNode(geometry: SCNBox(width: 0.04, height: 0.12, length: 0.01, chamferRadius: 0.005))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.7)
        root.addChildNode(f); return root
    }
    static func owlNestEgg(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOwlEgg-\(index)"
        let e = SCNNode(geometry: SCNSphere(radius: 0.04))
        e.scale = SCNVector3(0.8, 1.1, 0.8)
        e.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.5)
        root.addChildNode(e); return root
    }
    static func owlNestLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htOwlLeaf-\(index)"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.02, length: 0.14, chamferRadius: 0.005))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.32, alpha: 1), roughness: 0.85)
        root.addChildNode(l); return root
    }
    static func owlNestMoss() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlMossGeo"
        let m = SCNNode(geometry: SCNSphere(radius: 0.08))
        m.scale = SCNVector3(1.5, 0.4, 1.2)
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func owlNestBeak() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlBeakGeo"
        let b = SCNNode(geometry: SCNCone(topRadius: 0.005, bottomRadius: 0.02, height: 0.04))
        b.eulerAngles.x = .pi / 2
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.6, blue: 0.2, alpha: 1), roughness: 0.45)
        root.addChildNode(b); return root
    }
    static func owlNestBase() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlBaseGeo"
        let trunk = SCNNode(geometry: SCNCylinder(radius: 0.25, height: 0.15))
        trunk.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.9)
        root.addChildNode(trunk); return root
    }
    static func owlNestShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htOwlShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.4, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func treeHouseCabin() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeCabinGeo"
        let c = SCNNode(geometry: SCNBox(width: 1.4, height: 1.0, length: 1.2, chamferRadius: 0.03))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func treeHouseRoof() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeRoofGeo"
        let r = SCNNode(geometry: SCNBox(width: 1.6, height: 0.1, length: 1.4, chamferRadius: 0.02))
        r.eulerAngles.x = 0.2
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.shingles)
        r.castsShadow = true; root.addChildNode(r); return root
    }
    static func treeHouseLadder() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeLadderGeo"
        let side = SCNNode(geometry: SCNBox(width: 0.05, height: 1.5, length: 0.05, chamferRadius: 0.005))
        side.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.85)
        side.castsShadow = true; root.addChildNode(side)
        let side2 = side.clone(); side2.position.x = 0.35; root.addChildNode(side2)
        for i in 0..<5 {
            let rung = SCNNode(geometry: SCNBox(width: 0.38, height: 0.04, length: 0.05, chamferRadius: 0.005))
            rung.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.85)
            rung.position = SCNVector3(0.175, Float(i) * 0.28 - 0.55, 0)
            root.addChildNode(rung)
        }
        return root
    }
    static func treeHousePlatform() -> SCNNode {
        let root = SCNNode(); root.name = "htTreePlatformGeo"
        let p = SCNNode(geometry: SCNBox(width: 1.8, height: 0.08, length: 1.6, chamferRadius: 0.02))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func treeHouseRail(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTreeRail-\(index)"
        let r = SCNNode(geometry: SCNBox(width: 1.5, height: 0.06, length: 0.06, chamferRadius: 0.01))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85)
        root.addChildNode(r); return root
    }
    static func treeHouseWindow() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeWindowGeo"
        let w = SCNNode(geometry: SCNBox(width: 0.3, height: 0.3, length: 0.04, chamferRadius: 0.01))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.85, blue: 0.95, alpha: 0.7), roughness: 0.3, map: TextureFactory3D.greenhouseGlass)
        root.addChildNode(w); return root
    }
    static func treeHouseRope() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeRopeGeo"
        let r = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.2))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.8, map: TextureFactory3D.rope)
        root.addChildNode(r); return root
    }
    static func treeHouseTrunk() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeTrunkGeo"
        let t = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 2.5))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.9, map: TextureFactory3D.mossBark)
        t.castsShadow = true; root.addChildNode(t); return root
    }
    static func treeHouseLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTreeLeafCanopy-\(index)"
        let l = SCNNode(geometry: SCNSphere(radius: 0.4))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.85)
        root.addChildNode(l); return root
    }
    static func treeHouseLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.1, chamferRadius: 0.015))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func treeHouseBase() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.04))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.48, blue: 0.32, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func treeHouseShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htTreeShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.25), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func maypolePole() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypolePoleGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 2.4))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.85, blue: 0.88, alpha: 1), roughness: 0.4)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func maypoleRibbon(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleRibbon-\(index)"
        let colors: [(CGFloat, CGFloat, CGFloat)] = [(0.9,0.3,0.35),(0.95,0.75,0.25),(0.4,0.65,0.85),(0.5,0.75,0.4),(0.75,0.45,0.7),(0.95,0.55,0.3)]
        let c = colors[index % colors.count]
        let r = SCNNode(geometry: SCNBox(width: 0.06, height: 1.6, length: 0.015, chamferRadius: 0.005))
        r.eulerAngles.z = 0.4
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1), roughness: 0.65)
        root.addChildNode(r); return root
    }
    static func maypoleCrown() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleCrownGeo"
        let c = SCNNode(geometry: SCNSphere(radius: 0.15))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.85, blue: 0.35, alpha: 1), roughness: 0.4)
        root.addChildNode(c); return root
    }
    static func maypoleFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleFlower-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.05))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func maypoleBaseRing() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleRingGeo"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.04))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        root.addChildNode(r); return root
    }
    static func maypoleStream(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleStream-\(index)"
        let s = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 1.4))
        s.eulerAngles.z = 0.9
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.5, blue: 0.4, alpha: 1), roughness: 0.6)
        root.addChildNode(s); return root
    }
    static func maypoleWreath() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleWreathGeo"
        let w = SCNNode(geometry: SCNTorus(ringRadius: 0.2, pipeRadius: 0.04))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.8)
        root.addChildNode(w); return root
    }
    static func maypoleLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.12, length: 0.1, chamferRadius: 0.015))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        root.addChildNode(l); return root
    }
    static func maypoleGrass() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleGrassGeo"
        let g = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.02))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.32, alpha: 1), roughness: 0.95, map: TextureFactory3D.dryTurfTint)
        root.addChildNode(g); return root
    }
    static func maypoleBall() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleBallGeo"
        let b = SCNNode(geometry: SCNSphere(radius: 0.07))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.3, blue: 0.35, alpha: 1), roughness: 0.45)
        root.addChildNode(b); return root
    }
    static func maypoleBase() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 0.03))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func maypoleShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htMaypoleShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func sandboxFrame() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxFrameGeo"
        let f = SCNNode(geometry: SCNBox(width: 1.8, height: 0.25, length: 1.4, chamferRadius: 0.02))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        f.castsShadow = true; root.addChildNode(f); return root
    }
    static func sandboxSand() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxSandGeo"
        let s = SCNNode(geometry: SCNBox(width: 1.65, height: 0.12, length: 1.25, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.95, map: TextureFactory3D.sand)
        root.addChildNode(s); return root
    }
    static func sandboxBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.18))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.75, alpha: 1), roughness: 0.55)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func sandboxShovel() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxShovelGeo"
        let h = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.4))
        h.eulerAngles.z = 0.5
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(h); return root
    }
    static func sandboxCastle() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxCastleGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.25))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.9)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func sandboxToy(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxToy-\(index)"
        let t = SCNNode(geometry: SCNBox(width: 0.12, height: 0.08, length: 0.18, chamferRadius: 0.02))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.4, blue: 0.35, alpha: 1), roughness: 0.55)
        root.addChildNode(t); return root
    }
    static func sandboxRake() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxRakeGeo"
        let r = SCNNode(geometry: SCNBox(width: 0.25, height: 0.02, length: 0.08, chamferRadius: 0.005))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.45)
        root.addChildNode(r); return root
    }
    static func sandboxSieve() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxSieveGeo"
        let s = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.05))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1), roughness: 0.5)
        root.addChildNode(s); return root
    }
    static func sandboxBench() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxBenchGeo"
        let b = SCNNode(geometry: SCNBox(width: 0.8, height: 0.08, length: 0.3, chamferRadius: 0.015))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.26, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func sandboxUmbrella() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxUmbrellaGeo"
        let u = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.45, height: 0.25))
        u.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.4, alpha: 1), roughness: 0.7, map: TextureFactory3D.umbrellaCanopy)
        u.castsShadow = true; root.addChildNode(u); return root
    }
    static func sandboxBase() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.03))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func sandboxShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htSandboxShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.3, 1, 1.1); d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - Carousel / RaftDock / FlowerBoxExpand / Waterwheel (HT densify)

    static func carouselPlatform() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselPlatGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.12))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.75, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func carouselPole() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselPoleGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 1.8))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.4)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func carouselCanopy() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselCanopyGeo"
        let c = SCNNode(geometry: SCNCone(topRadius: 0.1, bottomRadius: 1.3, height: 0.45))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.35, blue: 0.35, alpha: 1), roughness: 0.7, map: TextureFactory3D.awningStripe)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func carouselHorse(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselHorse-\(index)"
        let body = SCNNode(geometry: SCNBox(width: 0.35, height: 0.25, length: 0.55, chamferRadius: 0.06))
        body.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.65)
        body.castsShadow = true; root.addChildNode(body)
        let head = SCNNode(geometry: SCNBox(width: 0.12, height: 0.15, length: 0.2, chamferRadius: 0.03))
        head.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.75, green: 0.55, blue: 0.4, alpha: 1), roughness: 0.65)
        head.position = SCNVector3(0, 0.15, 0.3); root.addChildNode(head); return root
    }
    static func carouselRod(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselRod-\(index)"
        let r = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.0))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.7, blue: 0.75, alpha: 1), roughness: 0.35)
        root.addChildNode(r); return root
    }
    static func carouselLight(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselLight-\(index)"
        let l = SCNNode(geometry: SCNSphere(radius: 0.04))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.85, blue: 0.4, alpha: 1), roughness: 0.3)
        root.addChildNode(l); return root
    }
    static func carouselTrim() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselTrimGeo"
        let t = SCNNode(geometry: SCNTorus(ringRadius: 1.15, pipeRadius: 0.04))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.3, alpha: 1), roughness: 0.45)
        root.addChildNode(t); return root
    }
    static func carouselSteps() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselStepsGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.1, length: 0.3, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func carouselTicket() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselTicketGeo"
        let t = SCNNode(geometry: SCNBox(width: 0.4, height: 0.7, length: 0.3, chamferRadius: 0.02))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        t.castsShadow = true; root.addChildNode(t); return root
    }
    static func carouselBanner() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselBannerGeo"
        let b = SCNNode(geometry: SCNBox(width: 0.8, height: 0.2, length: 0.03, chamferRadius: 0.01))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.75, alpha: 1), roughness: 0.7, map: TextureFactory3D.flagFabric)
        root.addChildNode(b); return root
    }
    static func carouselBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.5, height: 0.03))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.42, alpha: 1), roughness: 0.9, map: TextureFactory3D.cobbleStone)
        root.addChildNode(dirt); return root
    }
    static func carouselShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCarouselShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func raftDockDeck() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftDeckGeo"
        let d = SCNNode(geometry: SCNBox(width: 1.6, height: 0.1, length: 2.2, chamferRadius: 0.02))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.32, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        d.castsShadow = true; root.addChildNode(d); return root
    }
    static func raftDockLog(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaftLog-\(index)"
        let l = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 2.0))
        l.eulerAngles.z = .pi / 2
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.32, blue: 0.2, alpha: 1), roughness: 0.9, map: TextureFactory3D.mossBark)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func raftDockRope() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftRopeGeo"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.15, pipeRadius: 0.02))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.8, map: TextureFactory3D.rope)
        root.addChildNode(r); return root
    }
    static func raftDockPaddle() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftPaddleGeo"
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.1))
        shaft.eulerAngles.z = 0.4
        shaft.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(shaft)
        let blade = SCNNode(geometry: SCNBox(width: 0.2, height: 0.02, length: 0.3, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.7)
        blade.position = SCNVector3(0.15, -0.45, 0); root.addChildNode(blade); return root
    }
    static func raftDockCrate() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftCrateGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.35, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func raftDockBarrel() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftBarrelGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.4))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func raftDockPost(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htRaftPost-\(index)"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.07, height: 0.8))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.9)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func raftDockLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.1, chamferRadius: 0.015))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func raftDockLifeRing() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftLifeRingGeo"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.18, pipeRadius: 0.04))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.55)
        root.addChildNode(r); return root
    }
    static func raftDockWater() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftWaterGeo"
        let w = SCNNode(geometry: SCNBox(width: 3.0, height: 0.04, length: 3.0, chamferRadius: 0.02))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.7, alpha: 0.5), roughness: 0.2)
        root.addChildNode(w); return root
    }
    static func raftDockBase() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftBaseGeo"
        let bank = SCNNode(geometry: SCNBox(width: 3.2, height: 0.06, length: 1.0, chamferRadius: 0.02))
        bank.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.95)
        root.addChildNode(bank); return root
    }
    static func raftDockShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htRaftShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.35, blue: 0.4, alpha: 0.25), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 2.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func flowerBoxExpandBox() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerBoxGeo"
        let b = SCNNode(geometry: SCNBox(width: 1.5, height: 0.4, length: 0.45, chamferRadius: 0.025))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func flowerBoxExpandSoil() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerSoilGeo"
        let s = SCNNode(geometry: SCNBox(width: 1.4, height: 0.08, length: 0.35, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.95, map: TextureFactory3D.gardenSoil)
        root.addChildNode(s); return root
    }
    static func flowerBoxExpandBloom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerBloom-\(index)"
        let colors: [(CGFloat, CGFloat, CGFloat)] = [(0.9,0.35,0.45),(0.95,0.7,0.3),(0.65,0.4,0.75),(0.95,0.5,0.25),(0.4,0.65,0.85)]
        let c = colors[index % colors.count]
        let f = SCNNode(geometry: SCNSphere(radius: 0.055))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func flowerBoxExpandStem(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerStem-\(index)"
        let s = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.28))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.85)
        root.addChildNode(s); return root
    }
    static func flowerBoxExpandLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerLeaf-\(index)"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.02, length: 0.14, chamferRadius: 0.005))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.6, blue: 0.35, alpha: 1), roughness: 0.8)
        root.addChildNode(l); return root
    }
    static func flowerBoxExpandTrellis() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerTrellisGeo"
        let t = SCNNode(geometry: SCNBox(width: 1.4, height: 0.8, length: 0.04, chamferRadius: 0.01))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        t.castsShadow = true; root.addChildNode(t); return root
    }
    static func flowerBoxExpandVine(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerVine-\(index)"
        let v = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.7))
        v.eulerAngles.z = 0.25
        v.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(v); return root
    }
    static func flowerBoxExpandCan() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerCanGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.22))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.55)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func flowerBoxExpandLabel() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerLabelGeo"
        let lab = SCNNode(geometry: SCNBox(width: 0.25, height: 0.12, length: 0.02, chamferRadius: 0.005))
        lab.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(lab); return root
    }
    static func flowerBoxExpandBee() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerBeeGeo"
        let b = SCNNode(geometry: SCNSphere(radius: 0.025))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.75, blue: 0.2, alpha: 1), roughness: 0.45)
        root.addChildNode(b); return root
    }
    static func flowerBoxExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func flowerBoxExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htFlowerShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.6, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func waterwheelWheel() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelMainGeo"
        let rim = SCNNode(geometry: SCNTorus(ringRadius: 0.7, pipeRadius: 0.05))
        rim.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        rim.castsShadow = true; root.addChildNode(rim)
        let hub = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.15))
        hub.eulerAngles.x = .pi / 2
        hub.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.8)
        root.addChildNode(hub); return root
    }
    static func waterwheelPaddle(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelPaddle-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.35, height: 0.08, length: 0.2, chamferRadius: 0.01))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func waterwheelAxle() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelAxleGeo"
        let a = SCNNode(geometry: SCNCylinder(radius: 0.05, height: 1.2))
        a.eulerAngles.x = .pi / 2
        a.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.4)
        a.castsShadow = true; root.addChildNode(a); return root
    }
    static func waterwheelSupport(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWheelSupport-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.12, height: 1.0, length: 0.12, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func waterwheelFlume() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelFlumeGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.5, height: 0.15, length: 1.5, chamferRadius: 0.02))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85)
        f.castsShadow = true; root.addChildNode(f); return root
    }
    static func waterwheelSplash() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelSplashGeo"
        let s = SCNNode(geometry: SCNSphere(radius: 0.08))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.85, blue: 0.95, alpha: 0.5), roughness: 0.2)
        root.addChildNode(s); return root
    }
    static func waterwheelMillHouse() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelMillGeo"
        let m = SCNNode(geometry: SCNBox(width: 1.0, height: 0.9, length: 0.8, chamferRadius: 0.03))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.38, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        m.castsShadow = true; root.addChildNode(m); return root
    }
    static func waterwheelRoof() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelRoofGeo"
        let r = SCNNode(geometry: SCNBox(width: 1.15, height: 0.08, length: 0.95, chamferRadius: 0.015))
        r.eulerAngles.x = 0.2
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.shingles)
        r.castsShadow = true; root.addChildNode(r); return root
    }
    static func waterwheelGear() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelGearGeo"
        let g = SCNNode(geometry: SCNCylinder(radius: 0.2, height: 0.08))
        g.eulerAngles.x = .pi / 2
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.4)
        root.addChildNode(g); return root
    }
    static func waterwheelCreek() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelCreekGeo"
        let c = SCNNode(geometry: SCNBox(width: 2.5, height: 0.04, length: 1.2, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.7, alpha: 0.5), roughness: 0.2)
        root.addChildNode(c); return root
    }
    static func waterwheelBase() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelBaseGeo"
        let stone = SCNNode(geometry: SCNBox(width: 2.0, height: 0.15, length: 1.5, chamferRadius: 0.02))
        stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(stone); return root
    }
    static func waterwheelShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWheelShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.35, blue: 0.4, alpha: 0.25), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.2); d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - PaddleBoard / CanoeRack / StoneBench / GardenGateExpand (HT densify)

    static func paddleBoardDeck() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleDeckGeo"
        let d = SCNNode(geometry: SCNBox(width: 0.55, height: 0.08, length: 2.0, chamferRadius: 0.04))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.65, map: TextureFactory3D.crateWood)
        d.castsShadow = true; root.addChildNode(d); return root
    }
    static func paddleBoardFin() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleFinGeo"
        let f = SCNNode(geometry: SCNBox(width: 0.04, height: 0.2, length: 0.25, chamferRadius: 0.01))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.4, blue: 0.42, alpha: 1), roughness: 0.45)
        root.addChildNode(f); return root
    }
    static func paddleBoardPaddle() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleBladeGeo"
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 1.4))
        shaft.eulerAngles.z = 0.3
        shaft.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(shaft)
        let blade = SCNNode(geometry: SCNBox(width: 0.18, height: 0.02, length: 0.35, chamferRadius: 0.01))
        blade.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.7)
        blade.position = SCNVector3(0.1, -0.6, 0); root.addChildNode(blade); return root
    }
    static func paddleBoardRack() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleRackGeo"
        let r = SCNNode(geometry: SCNBox(width: 0.8, height: 0.9, length: 0.4, chamferRadius: 0.02))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        r.castsShadow = true; root.addChildNode(r); return root
    }
    static func paddleBoardLeash() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleLeashGeo"
        let l = SCNNode(geometry: SCNCylinder(radius: 0.01, height: 0.5))
        l.eulerAngles.z = 0.8
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.3, blue: 0.32, alpha: 1), roughness: 0.5)
        root.addChildNode(l); return root
    }
    static func paddleBoardBag() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleBagGeo"
        let b = SCNNode(geometry: SCNBox(width: 0.25, height: 0.2, length: 0.35, chamferRadius: 0.02))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.65, alpha: 1), roughness: 0.7)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func paddleBoardStand() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleStandGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.6, height: 0.15, length: 0.5, chamferRadius: 0.015))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func paddleBoardStripe() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleStripeGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.02, length: 0.08, chamferRadius: 0.005))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.55, blue: 0.75, alpha: 1), roughness: 0.55)
        root.addChildNode(s); return root
    }
    static func paddleBoardWater() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleWaterGeo"
        let w = SCNNode(geometry: SCNBox(width: 2.5, height: 0.04, length: 2.0, chamferRadius: 0.02))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.7, alpha: 0.45), roughness: 0.2)
        root.addChildNode(w); return root
    }
    static func paddleBoardShell() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleShellGeo"
        let s = SCNNode(geometry: SCNSphere(radius: 0.06))
        s.scale = SCNVector3(1.2, 0.5, 1.0)
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.75, alpha: 1), roughness: 0.6, map: TextureFactory3D.seashell)
        root.addChildNode(s); return root
    }
    static func paddleBoardBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleBaseGeo"
        let sand = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.03))
        sand.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.95, map: TextureFactory3D.sand)
        root.addChildNode(sand); return root
    }
    static func paddleBoardShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPaddleShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.35, blue: 0.4, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.2, 1, 2.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func canoeRackFrame() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeFrameGeo"
        let f = SCNNode(geometry: SCNBox(width: 1.8, height: 1.4, length: 0.5, chamferRadius: 0.02))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        f.castsShadow = true; root.addChildNode(f); return root
    }
    static func canoeRackHull(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeHull-\(index)"
        let h = SCNNode(geometry: SCNBox(width: 0.55, height: 0.25, length: 2.2, chamferRadius: 0.1))
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.75, map: TextureFactory3D.crateWood)
        h.castsShadow = true; root.addChildNode(h); return root
    }
    static func canoeRackBrace(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeBrace-\(index)"
        let b = SCNNode(geometry: SCNBox(width: 1.6, height: 0.06, length: 0.06, chamferRadius: 0.01))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.85)
        root.addChildNode(b); return root
    }
    static func canoeRackPaddle(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htCanoePaddle-\(index)"
        let shaft = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 1.2))
        shaft.eulerAngles.z = 0.2
        shaft.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(shaft); return root
    }
    static func canoeRackRope() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeRopeGeo"
        let r = SCNNode(geometry: SCNTorus(ringRadius: 0.1, pipeRadius: 0.015))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.8, map: TextureFactory3D.rope)
        root.addChildNode(r); return root
    }
    static func canoeRackCrate() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeCrateGeo"
        let c = SCNNode(geometry: SCNBox(width: 0.35, height: 0.28, length: 0.35, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func canoeRackLifeVest() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeVestGeo"
        let v = SCNNode(geometry: SCNBox(width: 0.3, height: 0.35, length: 0.12, chamferRadius: 0.03))
        v.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.55, blue: 0.15, alpha: 1), roughness: 0.6)
        root.addChildNode(v); return root
    }
    static func canoeRackSign() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeSignGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.5, height: 0.25, length: 0.03, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(s); return root
    }
    static func canoeRackBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.22))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.45, blue: 0.5, alpha: 1), roughness: 0.55)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func canoeRackLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.1, height: 0.14, length: 0.1, chamferRadius: 0.015))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.25, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func canoeRackBase() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeBaseGeo"
        let dirt = SCNNode(geometry: SCNBox(width: 2.5, height: 0.04, length: 2.5, chamferRadius: 0.015))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1), roughness: 0.95, map: TextureFactory3D.sand)
        root.addChildNode(dirt); return root
    }
    static func canoeRackShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htCanoeShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.28, green: 0.35, blue: 0.4, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 1.8); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func stoneBenchSeat() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneSeatGeo"
        let s = SCNNode(geometry: SCNBox(width: 1.4, height: 0.12, length: 0.45, chamferRadius: 0.03))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.58, blue: 0.52, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        s.castsShadow = true; root.addChildNode(s); return root
    }
    static func stoneBenchLeg(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStoneLeg-\(index)"
        let l = SCNNode(geometry: SCNBox(width: 0.2, height: 0.4, length: 0.4, chamferRadius: 0.02))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.53, blue: 0.48, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func stoneBenchBack() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneBackGeo"
        let b = SCNNode(geometry: SCNBox(width: 1.4, height: 0.5, length: 0.1, chamferRadius: 0.025))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.58, green: 0.56, blue: 0.5, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func stoneBenchCushion() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneCushionGeo"
        let c = SCNNode(geometry: SCNBox(width: 1.2, height: 0.06, length: 0.35, chamferRadius: 0.02))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.65, blue: 0.5, alpha: 1), roughness: 0.8)
        root.addChildNode(c); return root
    }
    static func stoneBenchMoss() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneMossGeo"
        let m = SCNNode(geometry: SCNSphere(radius: 0.08))
        m.scale = SCNVector3(1.5, 0.4, 1.0)
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.5, blue: 0.28, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func stoneBenchPlanter() -> SCNNode {
        let root = SCNNode(); root.name = "htStonePlanterGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.25))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.terracottaPot)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func stoneBenchBloom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htStoneBloom-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.04))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.6, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func stoneBenchPath() -> SCNNode {
        let root = SCNNode(); root.name = "htStonePathGeo"
        let path = SCNNode(geometry: SCNBox(width: 1.0, height: 0.03, length: 1.5, chamferRadius: 0.01))
        path.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(path); return root
    }
    static func stoneBenchLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.12, height: 0.16, length: 0.12, chamferRadius: 0.02))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func stoneBenchBook() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneBookGeo"
        let b = SCNNode(geometry: SCNBox(width: 0.15, height: 0.03, length: 0.2, chamferRadius: 0.005))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(b); return root
    }
    static func stoneBenchBase() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func stoneBenchShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htStoneShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func gardenGateExpandPost(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGatePost-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.15, height: 1.6, length: 0.15, chamferRadius: 0.02))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func gardenGateExpandDoor() -> SCNNode {
        let root = SCNNode(); root.name = "htGateDoorGeo"
        let d = SCNNode(geometry: SCNBox(width: 1.0, height: 1.3, length: 0.08, chamferRadius: 0.02))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        d.castsShadow = true; root.addChildNode(d); return root
    }
    static func gardenGateExpandArch() -> SCNNode {
        let root = SCNNode(); root.name = "htGateArchGeo"
        let a = SCNNode(geometry: SCNBox(width: 1.4, height: 0.12, length: 0.15, chamferRadius: 0.02))
        a.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        a.castsShadow = true; root.addChildNode(a); return root
    }
    static func gardenGateExpandHinge(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGateHinge-\(index)"
        let h = SCNNode(geometry: SCNBox(width: 0.08, height: 0.12, length: 0.04, chamferRadius: 0.005))
        h.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1), roughness: 0.4)
        root.addChildNode(h); return root
    }
    static func gardenGateExpandLatch() -> SCNNode {
        let root = SCNNode(); root.name = "htGateLatchGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.15, height: 0.06, length: 0.05, chamferRadius: 0.01))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.5, blue: 0.52, alpha: 1), roughness: 0.4)
        root.addChildNode(l); return root
    }
    static func gardenGateExpandVine(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGateVine-\(index)"
        let v = SCNNode(geometry: SCNCylinder(radius: 0.02, height: 0.9))
        v.eulerAngles.z = 0.3
        v.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.9)
        root.addChildNode(v); return root
    }
    static func gardenGateExpandBloom(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htGateBloom-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.045))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func gardenGateExpandLantern() -> SCNNode {
        let root = SCNNode(); root.name = "htGateLanternGeo"
        let l = SCNNode(geometry: SCNBox(width: 0.12, height: 0.16, length: 0.12, chamferRadius: 0.02))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.28, alpha: 1), roughness: 0.5)
        l.castsShadow = true; root.addChildNode(l); return root
    }
    static func gardenGateExpandPath() -> SCNNode {
        let root = SCNNode(); root.name = "htGatePathGeo"
        let path = SCNNode(geometry: SCNBox(width: 1.2, height: 0.03, length: 2.0, chamferRadius: 0.01))
        path.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.45, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(path); return root
    }
    static func gardenGateExpandSign() -> SCNNode {
        let root = SCNNode(); root.name = "htGateSignGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.4, height: 0.2, length: 0.03, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(s); return root
    }
    static func gardenGateExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htGateBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.1, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func gardenGateExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htGateShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.3, 1, 1.0); d.castsShadow = false; root.addChildNode(d); return root
    }



    // MARK: - Hopscotch / TireSwing / PottingShelf / WishingWellExpand (HT densify)

    static func hopscotchSquare(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHopSquare-\(index)"
        let s = SCNNode(geometry: SCNBox(width: 0.45, height: 0.02, length: 0.45, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.92, map: TextureFactory3D.stonePavers)
        root.addChildNode(s); return root
    }
    static func hopscotchChalk(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHopChalk-\(index)"
        let c = SCNNode(geometry: SCNBox(width: 0.08, height: 0.025, length: 0.025, chamferRadius: 0.005))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.95, blue: 0.92, alpha: 1), roughness: 0.7)
        root.addChildNode(c); return root
    }
    static func hopscotchNumber(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHopNum-\(index)"
        let n = SCNNode(geometry: SCNCylinder(radius: 0.06, height: 0.015))
        n.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.3, alpha: 1), roughness: 0.55)
        root.addChildNode(n); return root
    }
    static func hopscotchStone() -> SCNNode {
        let root = SCNNode(); root.name = "htHopStoneGeo"
        let s = SCNNode(geometry: SCNSphere(radius: 0.05))
        s.scale = SCNVector3(1.2, 0.5, 1.0)
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.48, blue: 0.45, alpha: 1), roughness: 0.9)
        root.addChildNode(s); return root
    }
    static func hopscotchBorder() -> SCNNode {
        let root = SCNNode(); root.name = "htHopBorderGeo"
        let b = SCNNode(geometry: SCNBox(width: 1.1, height: 0.015, length: 3.2, chamferRadius: 0.005))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.95, green: 0.95, blue: 0.9, alpha: 0.8), roughness: 0.75)
        root.addChildNode(b); return root
    }
    static func hopscotchBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htHopBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.12, height: 0.2))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.7, alpha: 1), roughness: 0.55)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func hopscotchShoe() -> SCNNode {
        let root = SCNNode(); root.name = "htHopShoeGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.12, height: 0.05, length: 0.25, chamferRadius: 0.02))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.35, blue: 0.3, alpha: 1), roughness: 0.7)
        root.addChildNode(s); return root
    }
    static func hopscotchFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htHopFlower-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.04))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.5, blue: 0.6, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func hopscotchSign() -> SCNNode {
        let root = SCNNode(); root.name = "htHopSignGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.35, height: 0.2, length: 0.03, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(s); return root
    }
    static func hopscotchPost() -> SCNNode {
        let root = SCNNode(); root.name = "htHopPostGeo"
        let p = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.6))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.48, green: 0.36, blue: 0.24, alpha: 1), roughness: 0.85)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func hopscotchBase() -> SCNNode {
        let root = SCNNode(); root.name = "htHopBaseGeo"
        let dirt = SCNNode(geometry: SCNBox(width: 1.5, height: 0.03, length: 3.5, chamferRadius: 0.01))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95, map: TextureFactory3D.dryTurfTint)
        root.addChildNode(dirt); return root
    }
    static func hopscotchShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htHopShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.6, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.2), roughness: 0.98)
        d.scale = SCNVector3(1.2, 1, 3.0); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func tireSwingTire() -> SCNNode {
        let root = SCNNode(); root.name = "htTireSwingTireGeo"
        let t = SCNNode(geometry: SCNTorus(ringRadius: 0.35, pipeRadius: 0.1))
        t.eulerAngles.x = .pi / 2
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.25, green: 0.25, blue: 0.28, alpha: 1), roughness: 0.85)
        t.castsShadow = true; root.addChildNode(t); return root
    }
    static func tireSwingRope(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTireRope-\(index)"
        let r = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 1.6))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.8, map: TextureFactory3D.rope)
        root.addChildNode(r); return root
    }
    static func tireSwingBranch() -> SCNNode {
        let root = SCNNode(); root.name = "htTireBranchGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 2.0))
        b.eulerAngles.z = .pi / 2
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.32, blue: 0.22, alpha: 1), roughness: 0.85, map: TextureFactory3D.mossBark)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func tireSwingTrunk() -> SCNNode {
        let root = SCNNode(); root.name = "htTireTrunkGeo"
        let t = SCNNode(geometry: SCNCylinder(radius: 0.3, height: 2.8))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.9, map: TextureFactory3D.mossBark)
        t.castsShadow = true; root.addChildNode(t); return root
    }
    static func tireSwingKnot() -> SCNNode {
        let root = SCNNode(); root.name = "htTireKnotGeo"
        let k = SCNNode(geometry: SCNSphere(radius: 0.05))
        k.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.75)
        root.addChildNode(k); return root
    }
    static func tireSwingSeatPad() -> SCNNode {
        let root = SCNNode(); root.name = "htTirePadGeo"
        let p = SCNNode(geometry: SCNBox(width: 0.3, height: 0.04, length: 0.3, chamferRadius: 0.015))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        root.addChildNode(p); return root
    }
    static func tireSwingLeaf(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htTireLeaf-\(index)"
        let l = SCNNode(geometry: SCNSphere(radius: 0.35))
        l.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.85)
        root.addChildNode(l); return root
    }
    static func tireSwingToy() -> SCNNode {
        let root = SCNNode(); root.name = "htTireToyGeo"
        let t = SCNNode(geometry: SCNSphere(radius: 0.06))
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.4, blue: 0.3, alpha: 1), roughness: 0.5)
        root.addChildNode(t); return root
    }
    static func tireSwingMulch() -> SCNNode {
        let root = SCNNode(); root.name = "htTireMulchGeo"
        let m = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.04))
        m.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1), roughness: 0.95)
        root.addChildNode(m); return root
    }
    static func tireSwingSign() -> SCNNode {
        let root = SCNNode(); root.name = "htTireSignGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.3, height: 0.18, length: 0.03, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(s); return root
    }
    static func tireSwingBase() -> SCNNode {
        let root = SCNNode(); root.name = "htTireBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.2, height: 0.03))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func tireSwingShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htTireShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.8, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.25), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

    static func pottingShelfFrame() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfFrameGeo"
        let f = SCNNode(geometry: SCNBox(width: 1.6, height: 1.5, length: 0.45, chamferRadius: 0.02))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        f.castsShadow = true; root.addChildNode(f); return root
    }
    static func pottingShelfBoard(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfBoard-\(index)"
        let b = SCNNode(geometry: SCNBox(width: 1.5, height: 0.05, length: 0.4, chamferRadius: 0.01))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func pottingShelfPot(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfPot-\(index)"
        let pot = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.18))
        pot.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.7, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.terracottaPot)
        pot.castsShadow = true; root.addChildNode(pot); return root
    }
    static func pottingShelfPlant(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfPlant-\(index)"
        let p = SCNNode(geometry: SCNSphere(radius: 0.08))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.35, green: 0.55, blue: 0.3, alpha: 1), roughness: 0.8)
        root.addChildNode(p); return root
    }
    static func pottingShelfTool(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfTool-\(index)"
        let t = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.35))
        t.eulerAngles.z = 0.5
        t.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(t); return root
    }
    static func pottingShelfSeedBag() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfSeedGeo"
        let b = SCNNode(geometry: SCNBox(width: 0.15, height: 0.1, length: 0.1, chamferRadius: 0.01))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.75, blue: 0.5, alpha: 1), roughness: 0.75)
        root.addChildNode(b); return root
    }
    static func pottingShelfWateringCan() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfCanGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.1, height: 0.2))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.55, blue: 0.45, alpha: 1), roughness: 0.55)
        c.castsShadow = true; root.addChildNode(c); return root
    }
    static func pottingShelfSoil() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfSoilGeo"
        let s = SCNNode(geometry: SCNBox(width: 0.3, height: 0.08, length: 0.2, chamferRadius: 0.01))
        s.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.3, blue: 0.2, alpha: 1), roughness: 0.95, map: TextureFactory3D.gardenSoil)
        root.addChildNode(s); return root
    }
    static func pottingShelfLabel() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfLabelGeo"
        let lab = SCNNode(geometry: SCNBox(width: 0.25, height: 0.12, length: 0.02, chamferRadius: 0.005))
        lab.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.85, blue: 0.7, alpha: 1), roughness: 0.75, map: TextureFactory3D.signBoard)
        root.addChildNode(lab); return root
    }
    static func pottingShelfGlove() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfGloveGeo"
        let g = SCNNode(geometry: SCNBox(width: 0.12, height: 0.04, length: 0.18, chamferRadius: 0.015))
        g.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.45, blue: 0.3, alpha: 1), roughness: 0.8)
        root.addChildNode(g); return root
    }
    static func pottingShelfBase() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfBaseGeo"
        let dirt = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.025))
        dirt.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.42, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.95)
        root.addChildNode(dirt); return root
    }
    static func pottingShelfShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htPotShelfShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.scale = SCNVector3(1.5, 1, 0.9); d.castsShadow = false; root.addChildNode(d); return root
    }

    static func wishingWellExpandWall() -> SCNNode {
        let root = SCNNode(); root.name = "htWishWallGeo"
        let w = SCNNode(geometry: SCNCylinder(radius: 0.7, height: 0.9))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.9, map: TextureFactory3D.wellStone)
        w.castsShadow = true; root.addChildNode(w); return root
    }
    static func wishingWellExpandRoof() -> SCNNode {
        let root = SCNNode(); root.name = "htWishRoofGeo"
        let r = SCNNode(geometry: SCNCone(topRadius: 0.05, bottomRadius: 0.95, height: 0.5))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.shingles)
        r.castsShadow = true; root.addChildNode(r); return root
    }
    static func wishingWellExpandPost(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWishPost-\(index)"
        let p = SCNNode(geometry: SCNBox(width: 0.1, height: 1.4, length: 0.1, chamferRadius: 0.015))
        p.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.5, green: 0.38, blue: 0.25, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        p.castsShadow = true; root.addChildNode(p); return root
    }
    static func wishingWellExpandBeam() -> SCNNode {
        let root = SCNNode(); root.name = "htWishBeamGeo"
        let b = SCNNode(geometry: SCNBox(width: 1.4, height: 0.1, length: 0.1, chamferRadius: 0.015))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.52, green: 0.4, blue: 0.28, alpha: 1), roughness: 0.85, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func wishingWellExpandBucket() -> SCNNode {
        let root = SCNNode(); root.name = "htWishBucketGeo"
        let b = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.25))
        b.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.4, blue: 0.25, alpha: 1), roughness: 0.8, map: TextureFactory3D.crateWood)
        b.castsShadow = true; root.addChildNode(b); return root
    }
    static func wishingWellExpandRope() -> SCNNode {
        let root = SCNNode(); root.name = "htWishRopeGeo"
        let r = SCNNode(geometry: SCNCylinder(radius: 0.015, height: 0.8))
        r.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.6, green: 0.5, blue: 0.35, alpha: 1), roughness: 0.8, map: TextureFactory3D.rope)
        root.addChildNode(r); return root
    }
    static func wishingWellExpandCrank() -> SCNNode {
        let root = SCNNode(); root.name = "htWishCrankGeo"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.04, height: 0.5))
        c.eulerAngles.z = .pi / 2
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.45, green: 0.35, blue: 0.25, alpha: 1), roughness: 0.7)
        root.addChildNode(c); return root
    }
    static func wishingWellExpandCoin(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWishCoin-\(index)"
        let c = SCNNode(geometry: SCNCylinder(radius: 0.03, height: 0.008))
        c.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.85, green: 0.7, blue: 0.3, alpha: 1), roughness: 0.35)
        root.addChildNode(c); return root
    }
    static func wishingWellExpandWater() -> SCNNode {
        let root = SCNNode(); root.name = "htWishWaterGeo"
        let w = SCNNode(geometry: SCNCylinder(radius: 0.55, height: 0.05))
        w.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.4, green: 0.58, blue: 0.7, alpha: 0.55), roughness: 0.2)
        root.addChildNode(w); return root
    }
    static func wishingWellExpandFlower(index: Int = 0) -> SCNNode {
        let root = SCNNode(); root.name = "htWishFlower-\(index)"
        let f = SCNNode(geometry: SCNSphere(radius: 0.045))
        f.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.9, green: 0.45, blue: 0.55, alpha: 1), roughness: 0.55)
        root.addChildNode(f); return root
    }
    static func wishingWellExpandBase() -> SCNNode {
        let root = SCNNode(); root.name = "htWishBaseGeo"
        let stone = SCNNode(geometry: SCNCylinder(radius: 1.0, height: 0.08))
        stone.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1), roughness: 0.9, map: TextureFactory3D.stonePavers)
        root.addChildNode(stone); return root
    }
    static func wishingWellExpandShadow() -> SCNNode {
        let root = SCNNode(); root.name = "htWishShadowGeo"
        let d = SCNNode(geometry: SCNCylinder(radius: 0.9, height: 0.015))
        d.geometry?.firstMaterial = Materials3D.matte(UIColor(red: 0.3, green: 0.35, blue: 0.28, alpha: 0.22), roughness: 0.98)
        d.castsShadow = false; root.addChildNode(d); return root
    }

}
