import SceneKit
import UIKit

/// Soft HT PumpkinCart accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPumpkinCartLook3D {

    static func applyAll(on root: SCNNode) {
        addPumpkinBed(on: root)
        addPumpkinFruit(on: root)
        addPumpkinStems(on: root)
        addPumpkinWheels(on: root)
        addPumpkinHandle(on: root)
        addPumpkinLeaves(on: root)
        addPumpkinSign(on: root)
        addPumpkinBasket(on: root)
        addPumpkinGourd(on: root)
        addPumpkinCloth(on: root)
        addPumpkinBase(on: root)
        addPumpkinShadow(on: root)
        polishPumpkinCartMaterials(on: root)
    }

    private static func addPumpkinBed(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinBed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinBed"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.pumpkinCartBed()
        b.position = SCNVector3(p.x - 0.5, 0.35, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPumpkinFruit(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinFruit", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinFruit"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let p2 = GeometryKit3D.pumpkinCartPumpkin(index: i)
            p2.position = SCNVector3(p.x - 0.9 + Float(i) * 0.2, 0.6, p.z + 0.75 + Float(i % 2) * 0.15)
            group.addChildNode(p2)
        }
        root.addChildNode(group)
    }

    private static func addPumpkinStems(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let s = GeometryKit3D.pumpkinCartStem(index: i)
            s.position = SCNVector3(p.x - 0.9 + Float(i) * 0.2, 0.75, p.z + 0.75 + Float(i % 2) * 0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPumpkinWheels(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinWheels", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinWheels"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let w = GeometryKit3D.pumpkinCartWheel(index: i)
            w.position = SCNVector3(p.x - 0.5 + Float(i) * 0.9 - 0.45, 0.2, p.z + 0.8)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addPumpkinHandle(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinHandle"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.pumpkinCartHandle()
        h.position = SCNVector3(p.x + 0.2, 0.5, p.z + 0.8)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addPumpkinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let l = GeometryKit3D.pumpkinCartLeaf(index: i)
            l.position = SCNVector3(p.x - 0.7 + Float(i) * 0.25, 0.55, p.z + 1.0)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addPumpkinSign(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinSign"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.pumpkinCartSign()
        s.position = SCNVector3(p.x - 0.5, 0.85, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPumpkinBasket(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinBasket"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.pumpkinCartBasket()
        b.position = SCNVector3(p.x - 1.1, 0.2, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPumpkinGourd(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinGourd", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinGourd"
        let p = WorldCoords3D.place(.gardenPlots)
        let g = GeometryKit3D.pumpkinCartGourd()
        g.position = SCNVector3(p.x - 0.3, 0.65, p.z + 0.95)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addPumpkinCloth(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.pumpkinCartCloth()
        c.position = SCNVector3(p.x - 0.5, 0.52, p.z + 0.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPumpkinBase(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.pumpkinCartBase()
        b.position = SCNVector3(p.x - 0.5, 0.01, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPumpkinShadow(on root: SCNNode) {
        if root.childNode(withName: "htPumpkinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPumpkinShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.pumpkinCartShadow()
        sh.position = SCNVector3(p.x - 0.5, 0.005, p.z + 0.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPumpkinCartMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
