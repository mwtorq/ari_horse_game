import SceneKit
import UIKit

/// Soft HT wash-rack accents — mats, hose reel, shampoo shelf, cross-ties, drain grate.
/// Sibling post-build only; complements WaterLook puddles without densify ownership.
enum HorseTalesWashLook3D {

    static func applyAll(on root: SCNNode) {
        addWashMats(on: root)
        addHoseReel(on: root)
        addShampooShelf(on: root)
        addCrossTies(on: root)
        addDrainGrate(on: root)
        addTowelHooks(on: root)
        addSoapBuckets(on: root)
        polishWashMaterials(on: root)
    }

    // MARK: - Mats

    /// Soft rubber wash mats — dark ranch neutrals, dry matte.
    private static func addWashMats(on root: SCNNode) {
        if root.childNode(withName: "htWashMats", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashMats"
        let p = WorldCoords3D.place(.washRack)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.washMat
        mat.roughness.contents = NSNumber(value: 0.92)
        for i in 0..<3 {
            let matNode = SCNNode(geometry: SCNPlane(width: 1.8, height: 1.2))
            matNode.geometry?.firstMaterial = mat
            matNode.eulerAngles.x = -.pi / 2
            matNode.position = SCNVector3(p.x + Float(i) * 1.9 - 1.9, 0.02, p.z)
            matNode.castsShadow = false
            matNode.name = "htWashMat-\(i)"
            group.addChildNode(matNode)
        }
        root.addChildNode(group)
    }

    // MARK: - Hose reel

    /// Soft hose reel on post — ranch wood + rope hose stand-in.
    private static func addHoseReel(on root: SCNNode) {
        if root.childNode(withName: "htHoseReel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseReel"
        let p = WorldCoords3D.place(.washRack)
        let reel = GeometryKit3D.hoseReel()
        reel.position = SCNVector3(p.x + 2.8, 0, p.z - 1.2)
        group.addChildNode(reel)
        root.addChildNode(group)
    }

    // MARK: - Shampoo shelf

    /// Soft shampoo / sponge shelf.
    private static func addShampooShelf(on root: SCNNode) {
        if root.childNode(withName: "htShampooShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShampooShelf"
        let p = WorldCoords3D.place(.washRack)
        let shelf = GeometryKit3D.shampooShelf()
        shelf.position = SCNVector3(p.x - 2.5, 1.2, p.z - 1.5)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Cross-ties

    /// Soft cross-tie ropes between wash posts.
    private static func addCrossTies(on root: SCNNode) {
        if root.childNode(withName: "htCrossTies", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrossTies"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let tie = GeometryKit3D.softRailBar(
                length: 2.2,
                radius: 0.02,
                material: Materials3D.rope()
            )
            tie.position = SCNVector3(p.x, 1.4, p.z + (i == 0 ? -0.8 : 0.8))
            tie.name = "htCrossTie-\(i)"
            group.addChildNode(tie)
        }
        root.addChildNode(group)
    }

    // MARK: - Drain

    /// Soft drain grate — metal ranch look, contained water cue.
    private static func addDrainGrate(on root: SCNNode) {
        if root.childNode(withName: "htWashDrain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashDrain"
        let p = WorldCoords3D.place(.washRack)
        let grate = GeometryKit3D.drainGrate()
        grate.position = SCNVector3(p.x, 0.03, p.z + 0.8)
        group.addChildNode(grate)
        root.addChildNode(group)
    }

    // MARK: - Towel hooks

    /// Soft towel hooks with hanging towel cards.
    private static func addTowelHooks(on root: SCNNode) {
        if root.childNode(withName: "htWashTowels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashTowels"
        let p = WorldCoords3D.place(.washRack)
        let rack = GeometryKit3D.tackPegRail()
        rack.position = SCNVector3(p.x + 2.5, 1.5, p.z + 1.0)
        group.addChildNode(rack)
        for i in 0..<3 {
            let towel = GeometryKit3D.beachTowel(
                color: [
                    UIColor(red: 0.85, green: 0.82, blue: 0.72, alpha: 1),
                    UIColor(red: 0.22, green: 0.4, blue: 0.55, alpha: 1),
                    UIColor(red: 0.55, green: 0.35, blue: 0.22, alpha: 1),
                ][i]
            )
            towel.eulerAngles.x = .pi / 2
            towel.scale = SCNVector3(0.6, 1, 0.5)
            towel.position = SCNVector3(p.x + 2.5 + Float(i) * 0.35 - 0.35, 1.1, p.z + 1.15)
            group.addChildNode(towel)
        }
        root.addChildNode(group)
    }

    // MARK: - Soap buckets

    /// Soft soap/sponge buckets at wash corners.
    private static func addSoapBuckets(on root: SCNNode) {
        if root.childNode(withName: "htSoapBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSoapBuckets"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let bucket = GeometryKit3D.ranchBucket(
                color: UIColor(red: 0.35, green: 0.45, blue: 0.5, alpha: 1)
            )
            bucket.position = SCNVector3(p.x - 1.5 + Float(i) * 1.2, 0, p.z + 1.5)
            group.addChildNode(bucket)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishWashMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("wash") || name.contains("hose") || name.contains("shampoo")
                || name.contains("drain") || name.contains("crosstie") || name.contains("soap") else { return }
            for mat in geo.materials {
                if name.contains("mat") || name.contains("drain") {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: name.contains("drain") ? 0.4 : 0.05)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                }
            }
        }
    }
}
