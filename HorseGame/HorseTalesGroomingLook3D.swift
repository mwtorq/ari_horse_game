import SceneKit
import UIKit

/// Soft HT grooming-aisle accents — curry rack, mane comb, polish shelf, show towels, mounting block.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGroomingLook3D {

    static func applyAll(on root: SCNNode) {
        addCurryRack(on: root)
        addManeCombBoard(on: root)
        addPolishShelf(on: root)
        addShowTowels(on: root)
        addMountingBlock(on: root)
        addHoofPickCaddy(on: root)
        addGroomingMat(on: root)
        addSprayBottleTray(on: root)
        polishGroomingMaterials(on: root)
    }

    // MARK: - Curry rack

    /// Soft curry / brush rack beside wash aisle.
    private static func addCurryRack(on root: SCNNode) {
        if root.childNode(withName: "htCurryRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCurryRack"
        let p = WorldCoords3D.place(.washRack)
        let rack = GeometryKit3D.curryBrushRack()
        rack.position = SCNVector3(p.x + 3.5, 1.1, p.z + 1.0)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Mane comb

    /// Soft mane/tail comb board.
    private static func addManeCombBoard(on root: SCNNode) {
        if root.childNode(withName: "htManeCombBoard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htManeCombBoard"
        let p = WorldCoords3D.place(.washRack)
        let board = GeometryKit3D.maneCombBoard()
        board.position = SCNVector3(p.x + 3.2, 1.5, p.z - 0.5)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    // MARK: - Polish shelf

    /// Soft coat-polish / oil bottle shelf.
    private static func addPolishShelf(on root: SCNNode) {
        if root.childNode(withName: "htPolishShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPolishShelf"
        let p = WorldCoords3D.place(.washRack)
        let shelf = GeometryKit3D.polishShelf()
        shelf.position = SCNVector3(p.x - 3.0, 1.3, p.z + 0.8)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Show towels

    /// Soft folded show towels on a rail.
    private static func addShowTowels(on root: SCNNode) {
        if root.childNode(withName: "htShowTowels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShowTowels"
        let p = WorldCoords3D.place(.washRack)
        let towels = GeometryKit3D.showTowelRail()
        towels.position = SCNVector3(p.x - 2.5, 1.6, p.z - 1.0)
        group.addChildNode(towels)
        root.addChildNode(group)
    }

    // MARK: - Mounting block

    /// Soft three-step mounting block.
    private static func addMountingBlock(on root: SCNNode) {
        if root.childNode(withName: "htMountingBlock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMountingBlock"
        let p = WorldCoords3D.place(.barn)
        let block = GeometryKit3D.mountingBlock()
        block.position = SCNVector3(p.x + 6.0, 0, p.z + 2.5)
        group.addChildNode(block)
        root.addChildNode(group)
    }

    // MARK: - Hoof pick caddy

    /// Soft hoof-pick / oil caddy.
    private static func addHoofPickCaddy(on root: SCNNode) {
        if root.childNode(withName: "htHoofPickCaddy", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoofPickCaddy"
        let p = WorldCoords3D.place(.washRack)
        let caddy = GeometryKit3D.hoofPickCaddy()
        caddy.position = SCNVector3(p.x + 1.5, 0.9, p.z - 1.4)
        group.addChildNode(caddy)
        root.addChildNode(group)
    }

    // MARK: - Grooming mat

    /// Soft dry grooming aisle mat.
    private static func addGroomingMat(on root: SCNNode) {
        if root.childNode(withName: "htGroomingMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomingMat"
        let p = WorldCoords3D.place(.washRack)
        let mat = SCNNode(geometry: SCNPlane(width: 2.4, height: 1.4))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.groomingMat
        m.roughness.contents = NSNumber(value: 0.94)
        mat.geometry?.firstMaterial = m
        mat.eulerAngles.x = -.pi / 2
        mat.position = SCNVector3(p.x, 0.02, p.z + 1.8)
        mat.castsShadow = false
        mat.name = "htGroomMatPlane"
        group.addChildNode(mat)
        root.addChildNode(group)
    }

    // MARK: - Spray tray

    /// Soft spray-bottle tray.
    private static func addSprayBottleTray(on root: SCNNode) {
        if root.childNode(withName: "htSprayTray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSprayTray"
        let p = WorldCoords3D.place(.washRack)
        let tray = GeometryKit3D.sprayBottleTray()
        tray.position = SCNVector3(p.x - 1.8, 1.0, p.z + 1.2)
        group.addChildNode(tray)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft fabric + wood tools — ranch neutrals, no chrome brushes.
    private static func polishGroomingMaterials(on root: SCNNode) {
        let names = [
            "htCurryRack", "htManeCombBoard", "htPolishShelf", "htShowTowels",
            "htMountingBlock", "htHoofPickCaddy", "htGroomingMat", "htSprayTray",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("towel") || n.contains("fabric") || n.contains("mat") {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("metal") || n.contains("pick") || n.contains("spray") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
