import SceneKit
import UIKit

/// Soft HT PantryShelf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPantryShelfLook3D {

    static func applyAll(on root: SCNNode) {
        addPantryBoard(on: root)
        addPantryJars(on: root)
        addPantryCans(on: root)
        addPantryBasket(on: root)
        addPantryBoxes(on: root)
        addPantryBrackets(on: root)
        addPantryLabel(on: root)
        addPantryCloth(on: root)
        addPantrySack(on: root)
        addPantryHooks(on: root)
        addPantryBase(on: root)
        addPantryShadow(on: root)
        polishPantryShelfMaterials(on: root)
    }

    private static func addPantryBoard(on root: SCNNode) {
        if root.childNode(withName: "htPantryBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryBoard"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.pantryShelfBoard()
        s.position = SCNVector3(p.x + 1.8, 0.5, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPantryJars(on root: SCNNode) {
        if root.childNode(withName: "htPantryJars", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryJars"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let j = GeometryKit3D.pantryShelfJar(index: i)
            j.position = SCNVector3(p.x + 1.5 + Float(i) * 0.18, 0.62, p.z - 0.5)
            group.addChildNode(j)
        }
        root.addChildNode(group)
    }

    private static func addPantryCans(on root: SCNNode) {
        if root.childNode(withName: "htPantryCans", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryCans"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let c = GeometryKit3D.pantryShelfCan(index: i)
            c.position = SCNVector3(p.x + 1.55 + Float(i) * 0.15, 0.6, p.z - 0.65)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addPantryBasket(on root: SCNNode) {
        if root.childNode(withName: "htPantryBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryBasket"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.pantryShelfBasket()
        b.position = SCNVector3(p.x + 2.15, 0.6, p.z - 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPantryBoxes(on root: SCNNode) {
        if root.childNode(withName: "htPantryBoxes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryBoxes"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.pantryShelfBox(index: i)
            b.position = SCNVector3(p.x + 1.45 + Float(i) * 0.2, 0.2, p.z - 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addPantryBrackets(on root: SCNNode) {
        if root.childNode(withName: "htPantryBrackets", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryBrackets"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let br = GeometryKit3D.pantryShelfBracket(index: i)
            br.position = SCNVector3(p.x + 1.5 + Float(i) * 0.6, 0.4, p.z - 0.65)
            group.addChildNode(br)
        }
        root.addChildNode(group)
    }

    private static func addPantryLabel(on root: SCNNode) {
        if root.childNode(withName: "htPantryLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryLabel"
        let p = WorldCoords3D.place(.barn)
        let lab = GeometryKit3D.pantryShelfLabel()
        lab.position = SCNVector3(p.x + 1.8, 0.75, p.z - 0.35)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addPantryCloth(on root: SCNNode) {
        if root.childNode(withName: "htPantryCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.pantryShelfCloth()
        c.position = SCNVector3(p.x + 1.8, 0.08, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPantrySack(on root: SCNNode) {
        if root.childNode(withName: "htPantrySack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantrySack"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.pantryShelfSack()
        s.position = SCNVector3(p.x + 2.1, 0.2, p.z - 0.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPantryHooks(on root: SCNNode) {
        if root.childNode(withName: "htPantryHooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryHooks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let h = GeometryKit3D.pantryShelfHook(index: i)
            h.position = SCNVector3(p.x + 1.6 + Float(i) * 0.15, 0.35, p.z - 0.4)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addPantryBase(on root: SCNNode) {
        if root.childNode(withName: "htPantryBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.pantryShelfBase()
        b.position = SCNVector3(p.x + 1.8, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPantryShadow(on root: SCNNode) {
        if root.childNode(withName: "htPantryShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPantryShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.pantryShelfShadow()
        sh.position = SCNVector3(p.x + 1.8, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPantryShelfMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
