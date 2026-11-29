import SceneKit
import UIKit

/// Soft HT feed-room accents at the barn — bins, scoops, scale, chalkboard, oat sacks.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFeedRoomLook3D {

    static func applyAll(on root: SCNNode) {
        addGrainBins(on: root)
        addScoopRack(on: root)
        addFeedScale(on: root)
        addRationChalkboard(on: root)
        addOatSacks(on: root)
        addSupplementShelf(on: root)
        addFeedCart(on: root)
        addMouseGuard(on: root)
        polishFeedRoomMaterials(on: root)
    }

    // MARK: - Grain bins

    /// Soft covered grain bins along barn aisle wall.
    private static func addGrainBins(on root: SCNNode) {
        if root.childNode(withName: "htGrainBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrainBins"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let bin = GeometryKit3D.grainBin(index: i)
            bin.position = SCNVector3(p.x - 3.5 + Float(i) * 1.1, 0, p.z - 2.8)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - Scoop rack

    /// Soft scoop / measure rack.
    private static func addScoopRack(on root: SCNNode) {
        if root.childNode(withName: "htScoopRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScoopRack"
        let p = WorldCoords3D.place(.barn)
        let rack = GeometryKit3D.scoopRack()
        rack.position = SCNVector3(p.x - 4.2, 1.3, p.z - 2.2)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Scale

    /// Soft feed scale platform.
    private static func addFeedScale(on root: SCNNode) {
        if root.childNode(withName: "htFeedScale", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedScale"
        let p = WorldCoords3D.place(.barn)
        let scale = GeometryKit3D.feedScale()
        scale.position = SCNVector3(p.x - 1.0, 0, p.z - 3.2)
        group.addChildNode(scale)
        root.addChildNode(group)
    }

    // MARK: - Chalkboard

    /// Soft ration chalkboard.
    private static func addRationChalkboard(on root: SCNNode) {
        if root.childNode(withName: "htRationBoard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRationBoard"
        let p = WorldCoords3D.place(.barn)
        let board = GeometryKit3D.rationChalkboard()
        board.position = SCNVector3(p.x + 0.5, 1.6, p.z - 3.0)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    // MARK: - Oat sacks

    /// Soft oat / sweet-feed sack stack.
    private static func addOatSacks(on root: SCNNode) {
        if root.childNode(withName: "htOatSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOatSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let sack = GeometryKit3D.feedSack()
            sack.position = SCNVector3(
                p.x + 1.5 + Float(i % 3) * 0.55,
                Float(i / 3) * 0.35,
                p.z - 2.5
            )
            sack.eulerAngles.y = Float(i) * 0.2
            group.addChildNode(sack)
        }
        root.addChildNode(group)
    }

    // MARK: - Supplement shelf

    /// Soft vitamin / supplement bottle shelf.
    private static func addSupplementShelf(on root: SCNNode) {
        if root.childNode(withName: "htSupplementShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSupplementShelf"
        let p = WorldCoords3D.place(.barn)
        let shelf = GeometryKit3D.supplementShelf()
        shelf.position = SCNVector3(p.x + 3.0, 1.4, p.z - 2.8)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Feed cart

    /// Soft aisle feed cart.
    private static func addFeedCart(on root: SCNNode) {
        if root.childNode(withName: "htFeedCart", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedCart"
        let p = WorldCoords3D.place(.barn)
        let cart = GeometryKit3D.feedCart()
        cart.position = SCNVector3(p.x + 2.0, 0, p.z - 1.5)
        group.addChildNode(cart)
        root.addChildNode(group)
    }

    // MARK: - Mouse guard

    /// Soft metal mouse-guard strip along bin bases.
    private static func addMouseGuard(on root: SCNNode) {
        if root.childNode(withName: "htMouseGuard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMouseGuard"
        let p = WorldCoords3D.place(.barn)
        let strip = GeometryKit3D.mouseGuardStrip()
        strip.position = SCNVector3(p.x - 1.8, 0.05, p.z - 3.1)
        group.addChildNode(strip)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft dry wood + matte metal bins — ranch neutrals.
    private static func polishFeedRoomMaterials(on root: SCNNode) {
        let names = [
            "htGrainBins", "htScoopRack", "htFeedScale", "htRationBoard",
            "htOatSacks", "htSupplementShelf", "htFeedCart", "htMouseGuard",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("sack") || n.contains("cloth") {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("metal") || n.contains("scale") || n.contains("guard") || n.contains("bin") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.35)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
