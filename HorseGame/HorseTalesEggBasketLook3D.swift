import SceneKit
import UIKit

/// Soft HT EggBasket accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesEggBasketLook3D {

    static func applyAll(on root: SCNNode) {
        addEggBowl(on: root)
        addEggFruit(on: root)
        addEggHandle(on: root)
        addEggNest(on: root)
        addEggCloth(on: root)
        addEggFeather(on: root)
        addEggCarton(on: root)
        addEggTable(on: root)
        addEggSign(on: root)
        addEggHen(on: root)
        addEggBase(on: root)
        addEggShadow(on: root)
        polishEggBasketMaterials(on: root)
    }

    private static func addEggBowl(on root: SCNNode) {
        if root.childNode(withName: "htEggBowl", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggBowl"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.eggBasketBowl()
        b.position = SCNVector3(p.x + 0.5, 0.6, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addEggFruit(on root: SCNNode) {
        if root.childNode(withName: "htEggFruit", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggFruit"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let e = GeometryKit3D.eggBasketEgg(index: i)
            e.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.1, 0.7 + Float(i / 4) * 0.08, p.z - 1.5)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addEggHandle(on root: SCNNode) {
        if root.childNode(withName: "htEggHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.eggBasketHandle()
        h.position = SCNVector3(p.x + 0.5, 0.8, p.z - 1.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addEggNest(on root: SCNNode) {
        if root.childNode(withName: "htEggNest", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggNest"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.eggBasketNest()
        n.position = SCNVector3(p.x + 0.5, 0.55, p.z - 1.5)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addEggCloth(on root: SCNNode) {
        if root.childNode(withName: "htEggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.eggBasketCloth()
        c.position = SCNVector3(p.x + 0.5, 0.52, p.z - 1.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addEggFeather(on root: SCNNode) {
        if root.childNode(withName: "htEggFeather", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggFeather"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.eggBasketFeather()
        f.position = SCNVector3(p.x + 0.7, 0.6, p.z - 1.4)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addEggCarton(on root: SCNNode) {
        if root.childNode(withName: "htEggCarton", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggCarton"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.eggBasketCarton()
        c.position = SCNVector3(p.x + 0.9, 0.55, p.z - 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addEggTable(on root: SCNNode) {
        if root.childNode(withName: "htEggTable", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggTable"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.eggBasketTable()
        t.position = SCNVector3(p.x + 0.5, 0.25, p.z - 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addEggSign(on root: SCNNode) {
        if root.childNode(withName: "htEggSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggSign"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.eggBasketSign()
        s.position = SCNVector3(p.x + 0.5, 0.85, p.z - 1.7)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addEggHen(on root: SCNNode) {
        if root.childNode(withName: "htEggHen", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggHen"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.eggBasketHen()
        h.position = SCNVector3(p.x + 0.1, 0.15, p.z - 1.3)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addEggBase(on root: SCNNode) {
        if root.childNode(withName: "htEggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.eggBasketBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addEggShadow(on root: SCNNode) {
        if root.childNode(withName: "htEggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEggShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.eggBasketShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z - 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishEggBasketMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
