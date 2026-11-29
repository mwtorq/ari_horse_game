import SceneKit
import UIKit

/// Soft HT PottingShelf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPottingShelfLook3D {

    static func applyAll(on root: SCNNode) {
        addPotShelfFrame(on: root)
        addPotShelfBoards(on: root)
        addPotShelfPots(on: root)
        addPotShelfPlants(on: root)
        addPotShelfTools(on: root)
        addPotShelfSeeds(on: root)
        addPotShelfCan(on: root)
        addPotShelfSoil(on: root)
        addPotShelfLabel(on: root)
        addPotShelfGlove(on: root)
        addPotShelfBase(on: root)
        addPotShelfShadow(on: root)
        polishPottingShelfMaterials(on: root)
    }

    private static func addPotShelfFrame(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfFrame"
        let p = WorldCoords3D.place(.frankGarden)
        let f = GeometryKit3D.pottingShelfFrame()
        f.position = SCNVector3(p.x + 1.2, 0.75, p.z - 0.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPotShelfBoards(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfBoards", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfBoards"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.pottingShelfBoard(index: i)
            b.position = SCNVector3(p.x + 1.2, 0.3 + Float(i) * 0.45, p.z - 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addPotShelfPots(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfPots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfPots"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let pot = GeometryKit3D.pottingShelfPot(index: i)
            pot.position = SCNVector3(p.x + 0.7 + Float(i % 3) * 0.4, 0.45 + Float(i / 3) * 0.45, p.z - 0.5)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addPotShelfPlants(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfPlants", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfPlants"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let pl = GeometryKit3D.pottingShelfPlant(index: i)
            pl.position = SCNVector3(p.x + 0.7 + Float(i % 3) * 0.4, 0.6 + Float(i / 3) * 0.45, p.z - 0.5)
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    }

    private static func addPotShelfTools(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfTools", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfTools"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let t = GeometryKit3D.pottingShelfTool(index: i)
            t.position = SCNVector3(p.x + 1.8, 0.5 + Float(i) * 0.2, p.z - 0.4)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addPotShelfSeeds(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfSeeds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfSeeds"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.pottingShelfSeedBag()
        s.position = SCNVector3(p.x + 1.6, 1.15, p.z - 0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPotShelfCan(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfCan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfCan"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.pottingShelfWateringCan()
        c.position = SCNVector3(p.x + 2.0, 0.12, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPotShelfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.pottingShelfSoil()
        s.position = SCNVector3(p.x + 0.6, 0.08, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPotShelfLabel(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfLabel"
        let p = WorldCoords3D.place(.frankGarden)
        let lab = GeometryKit3D.pottingShelfLabel()
        lab.position = SCNVector3(p.x + 1.2, 1.55, p.z - 0.5)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addPotShelfGlove(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfGlove", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfGlove"
        let p = WorldCoords3D.place(.frankGarden)
        let g = GeometryKit3D.pottingShelfGlove()
        g.position = SCNVector3(p.x + 1.5, 0.35, p.z - 0.35)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addPotShelfBase(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.pottingShelfBase()
        b.position = SCNVector3(p.x + 1.2, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPotShelfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPotShelfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPotShelfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.pottingShelfShadow()
        sh.position = SCNVector3(p.x + 1.2, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPottingShelfMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
