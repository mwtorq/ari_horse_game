import SceneKit
import UIKit

/// Soft HT PaddleBoard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPaddleBoardLook3D {

    static func applyAll(on root: SCNNode) {
        addPaddleDeck(on: root)
        addPaddleFin(on: root)
        addPaddleBlade(on: root)
        addPaddleRack(on: root)
        addPaddleLeash(on: root)
        addPaddleBag(on: root)
        addPaddleStand(on: root)
        addPaddleStripe(on: root)
        addPaddleWater(on: root)
        addPaddleShell(on: root)
        addPaddleBase(on: root)
        addPaddleShadow(on: root)
        polishPaddleBoardMaterials(on: root)
    }

    private static func addPaddleDeck(on root: SCNNode) {
        if root.childNode(withName: "htPaddleDeck", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleDeck"
        let p = WorldCoords3D.place(.beach)
        let d = GeometryKit3D.paddleBoardDeck()
        d.position = SCNVector3(p.x + 2.0, 0.2, p.z + 1.0)
        d.eulerAngles.y = 0.3
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addPaddleFin(on root: SCNNode) {
        if root.childNode(withName: "htPaddleFin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleFin"
        let p = WorldCoords3D.place(.beach)
        let f = GeometryKit3D.paddleBoardFin()
        f.position = SCNVector3(p.x + 2.0, 0.05, p.z + 1.8)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPaddleBlade(on root: SCNNode) {
        if root.childNode(withName: "htPaddleBlade", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleBlade"
        let p = WorldCoords3D.place(.beach)
        let pad = GeometryKit3D.paddleBoardPaddle()
        pad.position = SCNVector3(p.x + 2.4, 0.5, p.z + 1.0)
        group.addChildNode(pad)
        root.addChildNode(group)
    }

    private static func addPaddleRack(on root: SCNNode) {
        if root.childNode(withName: "htPaddleRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleRack"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.paddleBoardRack()
        r.position = SCNVector3(p.x + 3.2, 0.45, p.z + 0.8)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addPaddleLeash(on root: SCNNode) {
        if root.childNode(withName: "htPaddleLeash", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleLeash"
        let p = WorldCoords3D.place(.beach)
        let l = GeometryKit3D.paddleBoardLeash()
        l.position = SCNVector3(p.x + 2.2, 0.25, p.z + 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPaddleBag(on root: SCNNode) {
        if root.childNode(withName: "htPaddleBag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleBag"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.paddleBoardBag()
        b.position = SCNVector3(p.x + 2.8, 0.15, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPaddleStand(on root: SCNNode) {
        if root.childNode(withName: "htPaddleStand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleStand"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.paddleBoardStand()
        s.position = SCNVector3(p.x + 2.0, 0.08, p.z + 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPaddleStripe(on root: SCNNode) {
        if root.childNode(withName: "htPaddleStripe", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleStripe"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.paddleBoardStripe()
        s.position = SCNVector3(p.x + 2.0, 0.26, p.z + 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPaddleWater(on root: SCNNode) {
        if root.childNode(withName: "htPaddleWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleWater"
        let p = WorldCoords3D.place(.beach)
        let w = GeometryKit3D.paddleBoardWater()
        w.position = SCNVector3(p.x + 1.5, -0.05, p.z + 2.0)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addPaddleShell(on root: SCNNode) {
        if root.childNode(withName: "htPaddleShell", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleShell"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.paddleBoardShell()
        s.position = SCNVector3(p.x + 2.5, 0.06, p.z + 1.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPaddleBase(on root: SCNNode) {
        if root.childNode(withName: "htPaddleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.paddleBoardBase()
        b.position = SCNVector3(p.x + 2.0, 0.01, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPaddleShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaddleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaddleShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.paddleBoardShadow()
        sh.position = SCNVector3(p.x + 2.0, 0.005, p.z + 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPaddleBoardMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
