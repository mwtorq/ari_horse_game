import SceneKit
import UIKit

/// Nature biome look accents — lush HT foliage, dry turf, soft beach/forest.
/// Sibling nodes only; does not rewrite RanchSCNWorld or web biome configs (#43).
enum HorseTalesNatureLook3D {

    static func applyAll(on root: SCNNode) {
        polishFoliageNodes(on: root)
        addOrchardCanopyPuffs(on: root)
        addForestFernClusters(on: root)
        addBeachDriftwoodPair(on: root)
        addWildMeadowWildflowers(on: root)
        addDistantHillMounds(on: root)
        addPathEdgeGrass(on: root)
        addPondReedCluster(on: root)
        addRockScatterNearTrail(on: root)
    }

    /// Soft chunky rocks along house→barn trail — never Minecraft cuboids.
    private static func addRockScatterNearTrail(on root: SCNNode) {
        if root.childNode(withName: "htTrailRocks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailRocks"
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let t = 0.12 + Float(i) * 0.1
            let rock = GeometryKit3D.chunkyRock(
                radius: CGFloat(0.16 + Float(i % 3) * 0.05),
                squashY: 0.5,
                stretchZ: 1.15
            )
            rock.position = SCNVector3(
                a.x + (b.x - a.x) * t + (i % 2 == 0 ? 1.6 : -1.7),
                0.05,
                a.z + (b.z - a.z) * t
            )
            rock.eulerAngles.y = Float(i) * 0.9
            group.addChildNode(rock)
        }
        root.addChildNode(group)
    }

    /// Foliage/canopy nodes → saturated HT multiply, matte lambert.
    private static func polishFoliageNodes(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("foliage") || name.contains("canopy") || name.contains("leaf")
                || name.contains("bush") || name.contains("hedge") || name.contains("clump")
                || name.contains("meadow_clump") || name.contains("tree") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .lambert
                mat.metalness.contents = NSNumber(value: 0.0)
                mat.roughness.contents = NSNumber(value: 0.95)
                if mat.multiply.contents == nil {
                    mat.multiply.contents = name.contains("pine") || name.contains("dark") || name.contains("forest")
                        ? RanchPalette.sageDeep
                        : RanchPalette.htFoliageMultiply
                }
            }
        }
    }

    /// Soft orchard canopy puffs — chunky charming HT volumes (not egg prototypes alone).
    private static func addOrchardCanopyPuffs(on root: SCNNode) {
        if root.childNode(withName: "htOrchardPuffs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOrchardPuffs"
        let p = WorldCoords3D.place(.orchard)
        let mat = Materials3D.foliage(RanchPalette.meadowLit)
        let offsets: [(Float, Float)] = [
            (2.5, 1.2), (-2.2, 1.8), (1.0, -2.4), (-1.5, -1.6), (3.2, -0.8), (-3.0, 0.4),
        ]
        for (dx, dz) in offsets {
            let puff = GeometryKit3D.foliagePuff(radius: 0.85, material: mat)
            puff.position = SCNVector3(p.x + dx, 2.2, p.z + dz)
            group.addChildNode(puff)
            let trunk = GeometryKit3D.softCapsule(radius: 0.12, height: 2.0, material: Materials3D.bark())
            trunk.position = SCNVector3(p.x + dx, 1.0, p.z + dz)
            group.addChildNode(trunk)
        }
        root.addChildNode(group)
    }

    /// Soft fern-like blade clusters in forest — organic tapered blades.
    private static func addForestFernClusters(on root: SCNNode) {
        if root.childNode(withName: "htForestFerns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htForestFerns"
        let p = WorldCoords3D.place(.forest)
        let mat = Materials3D.foliage(RanchPalette.sageDeep)
        mat.isDoubleSided = true
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let clump = SCNNode()
            clump.position = SCNVector3(p.x + cos(a) * 4.0, 0.05, p.z + sin(a) * 4.0)
            for k in 0..<7 {
                let blade = GeometryKit3D.taperedBlade(
                    width: CGFloat(0.08 + Float(k % 3) * 0.02),
                    height: CGFloat(0.35 + Float(k) * 0.04),
                    material: mat,
                    curve: 0.18
                )
                blade.eulerAngles.y = Float(k) * 0.7
                blade.eulerAngles.z = -0.2
                blade.castsShadow = false
                clump.addChildNode(blade)
            }
            group.addChildNode(clump)
        }
        root.addChildNode(group)
    }

    /// Soft beach driftwood pair — wood + rope, dry sand contact.
    private static func addBeachDriftwoodPair(on root: SCNNode) {
        if root.childNode(withName: "htBeachDrift", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachDrift"
        let p = WorldCoords3D.place(.beach)
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for i in 0..<3 {
            let log = SCNNode(geometry: SCNCapsule(capRadius: 0.14, height: 1.8 + CGFloat(i) * 0.3))
            log.geometry?.firstMaterial = wood
            log.eulerAngles.z = .pi / 2
            log.eulerAngles.y = Float(i) * 0.4
            log.position = SCNVector3(p.x + Float(i) * 0.9 - 1.2, 0.14, p.z + 1.5 + Float(i) * 0.3)
            log.castsShadow = true
            group.addChildNode(log)
        }
        // Soft sand AO under logs
        let sandAO = SCNMaterial()
        sandAO.lightingModel = .constant
        sandAO.diffuse.contents = TextureFactory3D.htSoftContactAO
        sandAO.transparent.contents = TextureFactory3D.htSoftContactAO
        sandAO.transparencyMode = .aOne
        sandAO.writesToDepthBuffer = false
        let ao = SCNNode(geometry: SCNPlane(width: 4.0, height: 2.0))
        ao.geometry?.firstMaterial = sandAO
        ao.eulerAngles.x = -.pi / 2
        ao.position = SCNVector3(p.x, 0.02, p.z + 1.8)
        ao.renderingOrder = -2
        group.addChildNode(ao)
        root.addChildNode(group)
    }

    /// Dense soft wildflower tufts in wild meadow.
    private static func addWildMeadowWildflowers(on root: SCNNode) {
        if root.childNode(withName: "htWildflowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWildflowers"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<24 {
            let a = Float(i) / 24 * .pi * 2
            let r = 2.0 + Float(i % 5) * 0.9
            let tuft = GeometryKit3D.flowerTuft(scale: 0.7 + Float(i % 3) * 0.15)
            tuft.position = SCNVector3(p.x + cos(a) * r, 0.02, p.z + sin(a) * r * 0.85)
            group.addChildNode(tuft)
        }
        root.addChildNode(group)
    }

    /// Soft distant hill mounds — atmospheric HT haze volumes.
    private static func addDistantHillMounds(on root: SCNNode) {
        if root.childNode(withName: "htDistantHills", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDistantHills"
        let mat = Materials3D.foliage(RanchPalette.sage)
        mat.multiply.contents = UIColor(red: 0.70, green: 0.84, blue: 0.76, alpha: 1)
        let slots: [(Float, Float, Float)] = [
            (55, -40, 8), (-60, 35, 9), (48, 50, 7), (-52, -48, 8.5),
            (70, 10, 10), (-68, -15, 9),
        ]
        for (x, z, r) in slots {
            let hill = GeometryKit3D.hillMound(radius: CGFloat(r), heightScale: 0.32, material: mat)
            hill.position = SCNVector3(x, 0, z)
            hill.name = "htDistantHill"
            group.addChildNode(hill)
        }
        root.addChildNode(group)
    }

    /// Soft path-edge grass blades along house→barn path.
    private static func addPathEdgeGrass(on root: SCNNode) {
        if root.childNode(withName: "htPathEdgeGrass", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPathEdgeGrass"
        let a = WorldCoords3D.place(.house)
        let b = WorldCoords3D.place(.barn)
        let mat = Materials3D.foliage(RanchPalette.meadow)
        mat.isDoubleSided = true
        if let atlas = BundledModel3D.grassBladeAtlas {
            mat.diffuse.contents = atlas
            mat.multiply.contents = RanchPalette.htGrassMultiply
        }
        for t in stride(from: Float(0.1), through: 0.9, by: 0.08) {
            let cx = a.x + (b.x - a.x) * t
            let cz = a.z + (b.z - a.z) * t
            for side: Float in [-1, 1] {
                let blade = GeometryKit3D.taperedBlade(width: 0.12, height: 0.4, material: mat, curve: 0.1)
                blade.position = SCNVector3(cx + side * 1.3, 0.02, cz)
                blade.eulerAngles.y = side * 0.3
                blade.castsShadow = false
                group.addChildNode(blade)
            }
        }
        root.addChildNode(group)
    }

    /// Soft reed cluster at well pond edge — contained water accent.
    private static func addPondReedCluster(on root: SCNNode) {
        if root.childNode(withName: "htPondReeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPondReeds"
        let well = WorldCoords3D.place(.well)
        let mat = Materials3D.foliage(UIColor(red: 0.35, green: 0.52, blue: 0.28, alpha: 1))
        mat.isDoubleSided = true
        let pond = SCNVector3(well.x + 3.2, 0, well.z - 1.8)
        for i in 0..<14 {
            let a = Float(i) / 14 * .pi * 2
            let reed = GeometryKit3D.taperedBlade(
                width: 0.04,
                height: CGFloat(0.5 + Float(i % 4) * 0.08),
                material: mat,
                curve: 0.06
            )
            reed.position = SCNVector3(pond.x + cos(a) * 1.4, 0.02, pond.z + sin(a) * 0.9)
            reed.castsShadow = false
            group.addChildNode(reed)
        }
        root.addChildNode(group)
    }
}
