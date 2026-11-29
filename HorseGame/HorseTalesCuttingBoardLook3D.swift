import SceneKit
import UIKit

/// Soft HT CuttingBoard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCuttingBoardLook3D {

    static func applyAll(on root: SCNNode) {
        addCutBoard(on: root)
        addCutKnife(on: root)
        addCutCarrots(on: root)
        addCutOnion(on: root)
        addCutHerbs(on: root)
        addCutSlices(on: root)
        addCutBowl(on: root)
        addCutCloth(on: root)
        addCutCrumbs(on: root)
        addCutTomato(on: root)
        addCutBase(on: root)
        addCutShadow(on: root)
        polishCuttingBoardMaterials(on: root)
    }

    private static func addCutBoard(on root: SCNNode) {
        if root.childNode(withName: "htCutBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutBoard"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cuttingBoardBody()
        b.position = SCNVector3(p.x + 0.9, 0.1, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCutKnife(on root: SCNNode) {
        if root.childNode(withName: "htCutKnife", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutKnife"
        let p = WorldCoords3D.place(.house)
        let k = GeometryKit3D.cuttingBoardKnife()
        k.position = SCNVector3(p.x + 1.05, 0.14, p.z + 0.5)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addCutCarrots(on root: SCNNode) {
        if root.childNode(withName: "htCutCarrots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutCarrots"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let c = GeometryKit3D.cuttingBoardCarrot(index: i)
            c.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.12, p.z + 0.3)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCutOnion(on root: SCNNode) {
        if root.childNode(withName: "htCutOnion", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutOnion"
        let p = WorldCoords3D.place(.house)
        let o = GeometryKit3D.cuttingBoardOnion()
        o.position = SCNVector3(p.x + 0.7, 0.13, p.z + 0.5)
        group.addChildNode(o)
        root.addChildNode(group)
    }

    private static func addCutHerbs(on root: SCNNode) {
        if root.childNode(withName: "htCutHerbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutHerbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let h = GeometryKit3D.cuttingBoardHerb(index: i)
            h.position = SCNVector3(p.x + 1.1 + Float(i) * 0.06, 0.12, p.z + 0.3)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addCutSlices(on root: SCNNode) {
        if root.childNode(withName: "htCutSlices", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutSlices"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let s = GeometryKit3D.cuttingBoardSlice(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.05, 0.12, p.z + 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCutBowl(on root: SCNNode) {
        if root.childNode(withName: "htCutBowl", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutBowl"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cuttingBoardBowl()
        b.position = SCNVector3(p.x + 1.2, 0.12, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCutCloth(on root: SCNNode) {
        if root.childNode(withName: "htCutCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.cuttingBoardCloth()
        c.position = SCNVector3(p.x + 0.9, 0.06, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCutCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htCutCrumbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutCrumbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.cuttingBoardCrumb(index: i)
            c.position = SCNVector3(p.x + 0.8 + Float(i) * 0.06, 0.11, p.z + 0.35)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCutTomato(on root: SCNNode) {
        if root.childNode(withName: "htCutTomato", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutTomato"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.cuttingBoardTomato()
        t.position = SCNVector3(p.x + 1.15, 0.13, p.z + 0.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addCutBase(on root: SCNNode) {
        if root.childNode(withName: "htCutBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cuttingBoardBase()
        b.position = SCNVector3(p.x + 0.9, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCutShadow(on root: SCNNode) {
        if root.childNode(withName: "htCutShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCutShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.cuttingBoardShadow()
        sh.position = SCNVector3(p.x + 0.9, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCuttingBoardMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
