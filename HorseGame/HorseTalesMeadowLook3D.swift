import SceneKit
import UIKit

/// Soft HT wild-meadow accents — tall grass cards, butterfly motes, clover, stone seats.
/// Sibling post-build only; never owns RanchSCNWorld densify or #43 biome configs.
enum HorseTalesMeadowLook3D {

    static func applyAll(on root: SCNNode) {
        addTallGrassCards(on: root)
        addCloverPatches(on: root)
        addButterflyMotes(on: root)
        addMeadowStoneSeats(on: root)
        addWildflowerDrifts(on: root)
        addMeadowHaycocks(on: root)
        addFenceGapPosts(on: root)
        polishMeadowMaterials(on: root)
    }

    // MARK: - Tall grass

    /// Soft tall grass ribbon cards — dry HT meadow, never pond-green wet.
    private static func addTallGrassCards(on root: SCNNode) {
        if root.childNode(withName: "htTallGrass", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTallGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.tallGrass
        mat.isDoubleSided = true
        mat.roughness.contents = NSNumber(value: 0.95)
        mat.multiply.contents = RanchPalette.htGrassMultiply
        for i in 0..<16 {
            let card = SCNNode(geometry: SCNPlane(width: 0.45, height: 0.9))
            card.geometry?.firstMaterial = mat
            card.position = SCNVector3(
                p.x + Float(i % 8) * 1.1 - 4.0,
                0.45,
                p.z + Float(i / 8) * 1.6 - 1.5
            )
            card.eulerAngles.y = Float(i) * 0.4
            card.castsShadow = false
            card.name = "htTallGrass-\(i)"
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Clover

    /// Soft clover ground patches — cool emerald, dry matte.
    private static func addCloverPatches(on root: SCNNode) {
        if root.childNode(withName: "htCloverPatches", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCloverPatches"
        let p = WorldCoords3D.place(.wildMeadow)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.cloverPatch
        mat.roughness.contents = NSNumber(value: 0.96)
        mat.multiply.contents = RanchPalette.htGrassMultiply
        for i in 0..<8 {
            let patch = SCNNode(geometry: SCNPlane(width: 1.4, height: 1.1))
            patch.geometry?.firstMaterial = mat
            patch.eulerAngles.x = -.pi / 2
            patch.position = SCNVector3(
                p.x + Float(i % 4) * 2.0 - 3.0,
                0.025,
                p.z + Float(i / 4) * 2.2 - 1.0
            )
            patch.castsShadow = false
            group.addChildNode(patch)
        }
        root.addChildNode(group)
    }

    // MARK: - Butterflies

    /// Soft butterfly mote cards — HT meadow life.
    private static func addButterflyMotes(on root: SCNNode) {
        if root.childNode(withName: "htButterflies", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htButterflies"
        let p = WorldCoords3D.place(.wildMeadow)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.butterflyWing
        mat.transparency = 0.75
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<10 {
            let moth = SCNNode(geometry: SCNPlane(width: 0.2, height: 0.15))
            moth.geometry?.firstMaterial = mat
            moth.position = SCNVector3(
                p.x + Float(i % 5) * 1.5 - 3.0,
                0.8 + Float(i % 3) * 0.35,
                p.z + Float(i / 5) * 2.0 - 1.0
            )
            moth.eulerAngles.y = Float(i) * 0.7
            moth.castsShadow = false
            group.addChildNode(moth)
        }
        root.addChildNode(group)
    }

    // MARK: - Stone seats

    /// Soft chunky stone seats in meadow clearing.
    private static func addMeadowStoneSeats(on root: SCNNode) {
        if root.childNode(withName: "htMeadowSeats", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowSeats"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let a = Float(i) / 5 * .pi * 2
            let seat = GeometryKit3D.chunkyRock(radius: 0.35, squashY: 0.45, stretchZ: 1.1)
            seat.position = SCNVector3(p.x + cos(a) * 2.5, 0.1, p.z + sin(a) * 2.5)
            seat.name = "htMeadowSeat-\(i)"
            group.addChildNode(seat)
        }
        root.addChildNode(group)
    }

    // MARK: - Wildflower drifts

    /// Soft wildflower tuft drifts across meadow.
    private static func addWildflowerDrifts(on root: SCNNode) {
        if root.childNode(withName: "htMeadowFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowFlowers"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<14 {
            let tuft = GeometryKit3D.flowerTuft(scale: Float(0.7 + Double(i % 3) * 0.2))
            tuft.position = SCNVector3(
                p.x + Float(i % 7) * 1.3 - 4.0,
                0,
                p.z + Float(i / 7) * 2.0 - 1.5
            )
            group.addChildNode(tuft)
        }
        root.addChildNode(group)
    }

    // MARK: - Haycocks

    /// Soft haycock mounds — dry gold, never green.
    private static func addMeadowHaycocks(on root: SCNNode) {
        if root.childNode(withName: "htHaycocks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHaycocks"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let cock = GeometryKit3D.haycock()
            cock.position = SCNVector3(p.x + 5.0 + Float(i) * 1.8, 0, p.z - 2.0 + Float(i % 2) * 1.5)
            group.addChildNode(cock)
        }
        root.addChildNode(group)
    }

    // MARK: - Fence gap

    /// Soft broken fence gap posts at meadow edge.
    private static func addFenceGapPosts(on root: SCNNode) {
        if root.childNode(withName: "htMeadowFenceGap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowFenceGap"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let post = GeometryKit3D.fencePost(height: CGFloat(1.0 + Double(i) * 0.1))
            post.position = SCNVector3(p.x - 6.0 + Float(i) * 2.5, 0, p.z + 4.0)
            post.eulerAngles.z = Float(i - 1) * 0.12
            group.addChildNode(post)
        }
        let rail = GeometryKit3D.softRailBar(length: 2.0)
        rail.position = SCNVector3(p.x - 4.75, 0.7, p.z + 4.0)
        rail.eulerAngles.z = 0.2
        group.addChildNode(rail)
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishMeadowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("meadow") || name.contains("clover") || name.contains("tallgrass")
                || name.contains("haycock") || name.contains("butterfly") || name.contains("flower") else { return }
            for mat in geo.materials {
                mat.lightingModel = .lambert
                mat.roughness.contents = NSNumber(value: 0.95)
                mat.metalness.contents = NSNumber(value: 0.0)
                if name.contains("grass") || name.contains("clover") || name.contains("meadow") {
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htGrassMultiply
                    }
                }
            }
        }
    }
}
