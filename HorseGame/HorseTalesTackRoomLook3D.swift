import SceneKit
import UIKit

/// Soft HT tack-room / Gary accents — bridle racks, saddle pads, bit board, boot rack.
/// Sibling post-build only; complements ShopLook without densify / GameFlowViews ownership.
enum HorseTalesTackRoomLook3D {

    static func applyAll(on root: SCNNode) {
        addBridleRack(on: root)
        addSaddlePadStack(on: root)
        addBitBoard(on: root)
        addBootRack(on: root)
        addGirthHooks(on: root)
        addTackTrunk(on: root)
        addMirrorAccent(on: root)
        polishTackRoomMaterials(on: root)
    }

    // MARK: - Bridle rack

    /// Soft bridle / halter rack — peg rail with leather loop cards.
    private static func addBridleRack(on root: SCNNode) {
        if root.childNode(withName: "htBridleRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridleRack"
        let p = WorldCoords3D.place(.garyTack)
        let rail = GeometryKit3D.tackPegRail()
        rail.position = SCNVector3(p.x - 1.5, 1.6, p.z + 0.5)
        group.addChildNode(rail)
        for i in 0..<4 {
            let loop = GeometryKit3D.bridleLoop()
            loop.position = SCNVector3(p.x - 1.5 + Float(i) * 0.32 - 0.48, 1.35, p.z + 0.6)
            group.addChildNode(loop)
        }
        root.addChildNode(group)
    }

    // MARK: - Saddle pads

    /// Soft folded saddle-pad stack on shelf.
    private static func addSaddlePadStack(on root: SCNNode) {
        if root.childNode(withName: "htSaddlePads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSaddlePads"
        let p = WorldCoords3D.place(.garyTack)
        for i in 0..<5 {
            let pad = GeometryKit3D.saddlePadFold(
                color: [
                    UIColor(red: 0.16, green: 0.22, blue: 0.36, alpha: 1),
                    UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1),
                    UIColor(red: 0.28, green: 0.45, blue: 0.32, alpha: 1),
                    UIColor(red: 0.72, green: 0.62, blue: 0.42, alpha: 1),
                    UIColor(red: 0.35, green: 0.28, blue: 0.22, alpha: 1),
                ][i]
            )
            pad.position = SCNVector3(p.x + 1.2, 0.15 + Float(i) * 0.12, p.z + 0.8)
            pad.eulerAngles.y = Float(i) * 0.08
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Bit board

    /// Soft bit / hardware display board.
    private static func addBitBoard(on root: SCNNode) {
        if root.childNode(withName: "htBitBoard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBitBoard"
        let p = WorldCoords3D.place(.garyTack)
        let board = GeometryKit3D.bitBoard()
        board.position = SCNVector3(p.x + 0.5, 1.5, p.z + 1.8)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    // MARK: - Boot rack

    /// Soft riding-boot rack.
    private static func addBootRack(on root: SCNNode) {
        if root.childNode(withName: "htBootRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBootRack"
        let p = WorldCoords3D.place(.garyTack)
        let rack = GeometryKit3D.bootRack()
        rack.position = SCNVector3(p.x - 2.0, 0, p.z - 0.5)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Girth hooks

    /// Soft girth / stirrup leather hooks.
    private static func addGirthHooks(on root: SCNNode) {
        if root.childNode(withName: "htGirthHooks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGirthHooks"
        let p = WorldCoords3D.place(.garyTack)
        for i in 0..<3 {
            let strap = GeometryKit3D.leatherStrap()
            strap.position = SCNVector3(p.x + 2.0, 1.3 - Float(i) * 0.15, p.z + 0.3)
            group.addChildNode(strap)
        }
        root.addChildNode(group)
    }

    // MARK: - Tack trunk

    /// Soft tack trunk / chest.
    private static func addTackTrunk(on root: SCNNode) {
        if root.childNode(withName: "htTackTrunk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackTrunk"
        let p = WorldCoords3D.place(.garyTack)
        let trunk = GeometryKit3D.tackTrunk()
        trunk.position = SCNVector3(p.x, 0, p.z - 1.2)
        group.addChildNode(trunk)
        root.addChildNode(group)
    }

    // MARK: - Mirror

    /// Soft grooming mirror accent in tack room.
    private static func addMirrorAccent(on root: SCNNode) {
        if root.childNode(withName: "htTackMirror", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackMirror"
        let p = WorldCoords3D.place(.garyTack)
        let mirror = GeometryKit3D.arenaMirror()
        mirror.scale = SCNVector3(0.55, 0.7, 1)
        mirror.position = SCNVector3(p.x + 2.2, 1.3, p.z - 1.5)
        group.addChildNode(mirror)
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishTackRoomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("bridle") || name.contains("tack") || name.contains("pad")
                || name.contains("bit") || name.contains("boot") || name.contains("girth")
                || name.contains("trunk") || name.contains("leather") else { return }
            for mat in geo.materials {
                if name.contains("leather") || name.contains("bridle") || name.contains("strap") {
                    mat.roughness.contents = NSNumber(value: 0.72)
                    mat.metalness.contents = NSNumber(value: 0.05)
                } else if name.contains("metal") || name.contains("bit") {
                    mat.roughness.contents = NSNumber(value: 0.4)
                    mat.metalness.contents = NSNumber(value: 0.5)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.82)
                }
            }
        }
    }
}
