import SceneKit
import UIKit

/// Soft HT well accents — stone curb, sweep arm, buckets, moss stones, path to town.
/// Sibling post-build only; complements WaterLook foam without densify ownership.
enum HorseTalesWellLook3D {

    static func applyAll(on root: SCNNode) {
        addWellStoneCurb(on: root)
        addWellSweepArm(on: root)
        addWellBucketHook(on: root)
        addMossStoneRing(on: root)
        addWellToPlazaPath(on: root)
        addWellHerbPlanters(on: root)
        addWellLantern(on: root)
        addWellSittingStones(on: root)
        polishWellMaterials(on: root)
    }

    // MARK: - Sitting stones

    /// Soft sitting stones near well for NPC rest cue.
    private static func addWellSittingStones(on root: SCNNode) {
        if root.childNode(withName: "htWellSeats", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellSeats"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let a = Float(i) / 4 * .pi * 2 + 0.5
            let seat = GeometryKit3D.chunkyRock(radius: 0.32, squashY: 0.42, stretchZ: 1.15)
            seat.position = SCNVector3(p.x + cos(a) * 2.6, 0.1, p.z + sin(a) * 2.6)
            seat.name = "htWellSeat-\(i)"
            group.addChildNode(seat)
        }
        root.addChildNode(group)
    }

    // MARK: - Stone curb

    /// Soft well stone curb — chunky charming ring, never Minecraft blocks.
    private static func addWellStoneCurb(on root: SCNNode) {
        if root.childNode(withName: "htWellCurb", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellCurb"
        let p = WorldCoords3D.place(.well)
        for i in 0..<10 {
            let a = Float(i) / 10 * .pi * 2
            let rock = GeometryKit3D.chunkyRock(radius: 0.28, squashY: 0.5, stretchZ: 1.1)
            rock.position = SCNVector3(p.x + cos(a) * 1.35, 0.12, p.z + sin(a) * 1.35)
            rock.eulerAngles.y = a
            group.addChildNode(rock)
        }
        root.addChildNode(group)
    }

    // MARK: - Sweep arm

    /// Soft well sweep / shadoof arm — ranch wood charm.
    private static func addWellSweepArm(on root: SCNNode) {
        if root.childNode(withName: "htWellSweep", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellSweep"
        let p = WorldCoords3D.place(.well)
        let sweep = GeometryKit3D.wellSweep()
        sweep.position = SCNVector3(p.x + 1.6, 0, p.z)
        group.addChildNode(sweep)
        root.addChildNode(group)
    }

    // MARK: - Bucket hook

    /// Soft hanging bucket on sweep rope.
    private static func addWellBucketHook(on root: SCNNode) {
        if root.childNode(withName: "htWellBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellBucket"
        let p = WorldCoords3D.place(.well)
        let bucket = GeometryKit3D.ranchBucket(
            color: UIColor(red: 0.45, green: 0.38, blue: 0.28, alpha: 1)
        )
        bucket.position = SCNVector3(p.x - 0.2, 0.9, p.z)
        group.addChildNode(bucket)
        let rope = GeometryKit3D.softCapsule(
            radius: 0.015,
            height: 0.8,
            material: Materials3D.rope()
        )
        rope.position = SCNVector3(p.x - 0.2, 1.5, p.z)
        group.addChildNode(rope)
        root.addChildNode(group)
    }

    // MARK: - Moss stones

    /// Soft mossy stones around well — cool green wash on rock.
    private static func addMossStoneRing(on root: SCNNode) {
        if root.childNode(withName: "htWellMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellMoss"
        let p = WorldCoords3D.place(.well)
        let mat = Materials3D.matte(
            UIColor(red: 0.5, green: 0.52, blue: 0.48, alpha: 1),
            roughness: 0.9,
            map: TextureFactory3D.mossBark
        )
        mat.multiply.contents = UIColor(red: 0.5, green: 0.65, blue: 0.42, alpha: 1)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2 + 0.2
            let rock = GeometryKit3D.chunkyRock(radius: 0.2, squashY: 0.4, stretchZ: 1.2, material: mat)
            rock.position = SCNVector3(p.x + cos(a) * 2.0, 0.08, p.z + sin(a) * 2.0)
            group.addChildNode(rock)
        }
        root.addChildNode(group)
    }

    // MARK: - Path to plaza

    /// Soft dirt path ribbons well→town plaza.
    private static func addWellToPlazaPath(on root: SCNNode) {
        if root.childNode(withName: "htWellPlazaPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellPlazaPath"
        let a = WorldCoords3D.place(.well)
        let b = WorldCoords3D.place(.townPlaza)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.pathRibbon
        mat.transparency = 0.85
        mat.writesToDepthBuffer = false
        for i in 0..<8 {
            let t = 0.12 + Float(i) * 0.1
            let card = SCNNode(geometry: SCNPlane(width: 2.0, height: 1.3))
            card.geometry?.firstMaterial = mat
            card.eulerAngles.x = -.pi / 2
            card.position = SCNVector3(
                a.x + (b.x - a.x) * t,
                0.02,
                a.z + (b.z - a.z) * t
            )
            card.eulerAngles.y = atan2(b.x - a.x, b.z - a.z)
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Herb planters

    /// Soft herb planters flanking well approach.
    private static func addWellHerbPlanters(on root: SCNNode) {
        if root.childNode(withName: "htWellHerbs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellHerbs"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let pot = GeometryKit3D.herbPlanter()
            pot.position = SCNVector3(p.x + (i < 2 ? -2.2 : 2.2), 0, p.z + Float(i % 2) * 1.2 - 0.6)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    // MARK: - Lantern

    /// Soft warm lantern near well for evening HT read.
    private static func addWellLantern(on root: SCNNode) {
        if root.childNode(withName: "htWellLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWellLantern"
        let p = WorldCoords3D.place(.well)
        let post = GeometryKit3D.fencePost(height: 1.8)
        post.position = SCNVector3(p.x + 2.0, 0, p.z + 1.5)
        group.addChildNode(post)
        let lantern = GeometryKit3D.ranchLantern()
        lantern.position = SCNVector3(p.x + 2.0, 1.7, p.z + 1.5)
        group.addChildNode(lantern)
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishWellMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("well") || name.contains("sweep") || name.contains("curb") else { return }
            for mat in geo.materials {
                if name.contains("moss") {
                    mat.lightingModel = .lambert
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = UIColor(red: 0.5, green: 0.65, blue: 0.42, alpha: 1)
                    }
                } else {
                    mat.roughness.contents = NSNumber(value: 0.85)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
