import SceneKit
import UIKit

/// Show-venue look accents — dry sand/dirt, soft rails, HT charm props.
/// Sibling nodes only; does not rewrite RanchSCNWorld densify arenas.
enum HorseTalesArenaLook3D {

    static func applyAll(on root: SCNNode) {
        polishArenaSurfaces(on: root)
        addBarrelPatternPads(on: root)
        addRaceStartFlags(on: root)
        addJumpGroundLines(on: root)
        addDressageCenterDiamond(on: root)
        addSpectatorBenches(on: root)
        addWaterBucketRows(on: root)
        addPaddockGatePosts(on: root)
        addEntryConeRow(on: root)
    }

    /// Soft entry cones at barrel chute — terracotta ranch neutrals.
    private static func addEntryConeRow(on root: SCNNode) {
        if root.childNode(withName: "htEntryCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htEntryCones"
        let p = WorldCoords3D.place(.barrelArena)
        let mat = Materials3D.satin(RanchPalette.terracotta, roughness: 0.7)
        for i in 0..<6 {
            let cone = SCNNode(geometry: SCNCone(topRadius: 0.02, bottomRadius: 0.14, height: 0.45))
            cone.geometry?.firstMaterial = mat
            cone.position = SCNVector3(p.x - 1.5 + Float(i) * 0.55, 0.22, p.z - 5.5)
            cone.castsShadow = true
            group.addChildNode(cone)
        }
        root.addChildNode(group)
    }

    /// Dry matte arena floors — ban pond-green / wet gloss.
    private static func polishArenaSurfaces(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard name.contains("arena") || name.contains("ring") || name.contains("track")
                || name.contains("paddock") || name.contains("course") else { return }
            guard let geo = node.geometry else { return }
            for mat in geo.materials {
                mat.lightingModel = .lambert
                mat.metalness.contents = NSNumber(value: 0.0)
                mat.roughness.contents = NSNumber(value: 0.96)
                if name.contains("dressage") || name.contains("sand") {
                    mat.diffuse.contents = TextureFactory3D.sand
                    mat.multiply.contents = RanchPalette.sand
                } else if name.contains("race") || name.contains("dirt") || name.contains("barrel") || name.contains("jump") {
                    mat.diffuse.contents = TextureFactory3D.dirt
                    mat.multiply.contents = RanchPalette.dirt
                }
                mat.diffuse.wrapS = .repeat
                mat.diffuse.wrapT = .repeat
            }
        }
    }

    /// Soft dirt pads at barrel cloverleaf points.
    private static func addBarrelPatternPads(on root: SCNNode) {
        if root.childNode(withName: "htBarrelPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelPads"
        let p = WorldCoords3D.place(.barrelArena)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.dirtStamp
        mat.transparent.contents = TextureFactory3D.dirtStamp
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        let offsets: [(Float, Float)] = [(0, -3.2), (-2.8, 2.2), (2.8, 2.2)]
        for (dx, dz) in offsets {
            let pad = SCNNode(geometry: SCNPlane(width: 2.2, height: 2.2))
            pad.geometry?.firstMaterial = mat
            pad.eulerAngles.x = -.pi / 2
            pad.position = SCNVector3(p.x + dx, 0.02, p.z + dz)
            pad.renderingOrder = -1
            group.addChildNode(pad)
            // Soft barrel stand-in accent (terracotta ranch, not pink)
            let barrel = SCNNode(geometry: SCNCylinder(radius: 0.35, height: 0.85))
            barrel.geometry?.firstMaterial = Materials3D.satin(RanchPalette.terracotta, roughness: 0.72)
            barrel.position = SCNVector3(p.x + dx, 0.45, p.z + dz)
            barrel.castsShadow = true
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    /// Soft race start flags — cream/navy ranch neutrals.
    private static func addRaceStartFlags(on root: SCNNode) {
        if root.childNode(withName: "htRaceFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceFlags"
        let p = WorldCoords3D.place(.raceTrack)
        let wood = Materials3D.wood()
        let flagMat = Materials3D.fabric(UIColor(red: 0.14, green: 0.22, blue: 0.40, alpha: 1))
        flagMat.isDoubleSided = true
        for xSign: Float in [-1, 1] {
            let post = GeometryKit3D.softCapsule(radius: 0.05, height: 2.4, material: wood)
            post.position = SCNVector3(p.x + xSign * 3.2, 1.2, p.z - 8.5)
            let flag = GeometryKit3D.ribbonCard(width: 0.7, height: 0.45, material: flagMat)
            flag.position = SCNVector3(xSign * 0.4, 1.0, 0)
            post.addChildNode(flag)
            group.addChildNode(post)
        }
        // Soft start line sand stripe
        let line = SCNNode(geometry: SCNBox(width: 6.5, height: 0.04, length: 0.35, chamferRadius: 0.01))
        line.geometry?.firstMaterial = Materials3D.matte(RanchPalette.cream, roughness: 0.95)
        line.position = SCNVector3(p.x, 0.03, p.z - 8.5)
        group.addChildNode(line)
        root.addChildNode(group)
    }

    /// Soft ground guide lines for jump approach — dry dirt, not green.
    private static func addJumpGroundLines(on root: SCNNode) {
        if root.childNode(withName: "htJumpLines", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJumpLines"
        let p = WorldCoords3D.place(.jumpArena)
        let mat = Materials3D.dirt()
        for i in 0..<4 {
            let line = SCNNode(geometry: SCNBox(width: 0.12, height: 0.03, length: 8.0, chamferRadius: 0.01))
            line.geometry?.firstMaterial = mat
            line.position = SCNVector3(p.x + Float(i) * 1.6 - 2.4, 0.02, p.z)
            group.addChildNode(line)
        }
        root.addChildNode(group)
    }

    /// Soft dressage center diamond — cream rails on sand.
    private static func addDressageCenterDiamond(on root: SCNNode) {
        if root.childNode(withName: "htDressageDiamond", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageDiamond"
        let p = WorldCoords3D.place(.dressageArena)
        let cream = Materials3D.matte(RanchPalette.cream, roughness: 0.9)
        for i in 0..<4 {
            let a = Float(i) / 4 * .pi * 2 + .pi / 4
            let rail = SCNNode(geometry: SCNBox(width: 1.6, height: 0.05, length: 0.1, chamferRadius: 0.02))
            rail.geometry?.firstMaterial = cream
            rail.position = SCNVector3(p.x + cos(a) * 0.9, 0.04, p.z + sin(a) * 0.55)
            rail.eulerAngles.y = a
            group.addChildNode(rail)
        }
        root.addChildNode(group)
    }

    /// Soft spectator benches near arenas — wood ranch neutrals.
    private static func addSpectatorBenches(on root: SCNNode) {
        if root.childNode(withName: "htSpecBenches", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSpecBenches"
        let wood = Materials3D.wood(RanchPalette.woodLight)
        let places: [(WorldPlace, Float, Float)] = [
            (.jumpArena, 7.5, 0), (.dressageArena, -7.0, 1.5),
            (.barrelArena, 6.5, -1.0), (.raceTrack, 10.0, 0),
        ]
        for (place, dx, dz) in places {
            let p = WorldCoords3D.place(place)
            let seat = SCNNode(geometry: SCNBox(width: 2.4, height: 0.12, length: 0.45, chamferRadius: 0.03))
            seat.geometry?.firstMaterial = wood
            seat.position = SCNVector3(p.x + dx, 0.45, p.z + dz)
            seat.castsShadow = true
            let back = SCNNode(geometry: SCNBox(width: 2.4, height: 0.55, length: 0.08, chamferRadius: 0.02))
            back.geometry?.firstMaterial = wood
            back.position = SCNVector3(0, 0.3, -0.22)
            seat.addChildNode(back)
            for xSign: Float in [-1, 1] {
                let leg = GeometryKit3D.softCapsule(radius: 0.04, height: 0.4, material: wood)
                leg.position = SCNVector3(xSign * 1.0, -0.25, 0)
                seat.addChildNode(leg)
            }
            group.addChildNode(seat)
        }
        root.addChildNode(group)
    }

    /// Soft water bucket rows at race/jump — contained water only.
    private static func addWaterBucketRows(on root: SCNNode) {
        if root.childNode(withName: "htWaterBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterBuckets"
        let wood = Materials3D.wood()
        let water = Materials3D.water()
        for place in [WorldPlace.raceTrack, .jumpArena] {
            let p = WorldCoords3D.place(place)
            for i in 0..<4 {
                let bucket = SCNNode(geometry: SCNCylinder(radius: 0.18, height: 0.35))
                bucket.geometry?.firstMaterial = wood
                bucket.position = SCNVector3(p.x - 5.5 + Float(i) * 0.5, 0.18, p.z + 5.2)
                bucket.castsShadow = true
                let fill = SCNNode(geometry: SCNCylinder(radius: 0.15, height: 0.08))
                fill.geometry?.firstMaterial = water
                fill.position.y = 0.1
                fill.name = "htBucketFill"
                bucket.addChildNode(fill)
                group.addChildNode(bucket)
            }
        }
        root.addChildNode(group)
    }

    /// Soft paddock gate post pair near pasture — wood, charming HT.
    private static func addPaddockGatePosts(on root: SCNNode) {
        if root.childNode(withName: "htPaddockPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockPosts"
        let p = WorldCoords3D.place(.pasture)
        let wood = Materials3D.wood(RanchPalette.woodLight)
        for zSign: Float in [-1, 1] {
            let bay = GeometryKit3D.fenceBay(width: 2.2, material: wood)
            bay.position = SCNVector3(p.x + 9.8, 0, p.z + zSign * 2.5)
            bay.eulerAngles.y = .pi / 2
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }
}
