import SceneKit
import UIKit

/// Soft HT FlowerCart accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFlowerCartLook3D {

    static func applyAll(on root: SCNNode) {
        addCartBed(on: root)
        addCartWheels(on: root)
        addCartHandle(on: root)
        addCartBlooms(on: root)
        addCartLeaves(on: root)
        addCartPots(on: root)
        addCartAxle(on: root)
        addCartCloth(on: root)
        addCartSign(on: root)
        addCartRibbon(on: root)
        addCartBase(on: root)
        addCartShadow(on: root)
        polishFlowerCartMaterials(on: root)
    }

    private static func addCartBed(on root: SCNNode) {
        if root.childNode(withName: "htCartBed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartBed"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.flowerCartBed()
        b.position = SCNVector3(p.x + 0.8, 0.25, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCartWheels(on root: SCNNode) {
        if root.childNode(withName: "htCartWheels", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartWheels"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let w = GeometryKit3D.flowerCartWheel(index: i)
            w.position = SCNVector3(p.x + 0.65 + Float(i) * 0.3, 0.12, p.z + 0.4)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addCartHandle(on root: SCNNode) {
        if root.childNode(withName: "htCartHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartHandle"
        let p = WorldCoords3D.place(.frankGarden)
        let h = GeometryKit3D.flowerCartHandle()
        h.position = SCNVector3(p.x + 1.15, 0.4, p.z + 0.4)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addCartBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCartBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<6 {
            let b = GeometryKit3D.flowerCartBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 3) * 0.15, 0.4 + Float(i / 3) * 0.08, p.z + 0.3 + Float(i % 2) * 0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addCartLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCartLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let l = GeometryKit3D.flowerCartLeaf(index: i)
            l.position = SCNVector3(p.x + 0.65 + Float(i) * 0.1, 0.35, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addCartPots(on root: SCNNode) {
        if root.childNode(withName: "htCartPots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartPots"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let pot = GeometryKit3D.flowerCartPot(index: i)
            pot.position = SCNVector3(p.x + 0.6 + Float(i) * 0.15, 0.32, p.z + 0.4)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addCartAxle(on root: SCNNode) {
        if root.childNode(withName: "htCartAxle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartAxle"
        let p = WorldCoords3D.place(.frankGarden)
        let a = GeometryKit3D.flowerCartAxle()
        a.position = SCNVector3(p.x + 0.8, 0.12, p.z + 0.4)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addCartCloth(on root: SCNNode) {
        if root.childNode(withName: "htCartCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.flowerCartCloth()
        c.position = SCNVector3(p.x + 0.8, 0.08, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCartSign(on root: SCNNode) {
        if root.childNode(withName: "htCartSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartSign"
        let p = WorldCoords3D.place(.frankGarden)
        let lab = GeometryKit3D.flowerCartSign()
        lab.position = SCNVector3(p.x + 0.8, 0.5, p.z + 0.55)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addCartRibbon(on root: SCNNode) {
        if root.childNode(withName: "htCartRibbon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartRibbon"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.flowerCartRibbon()
        r.position = SCNVector3(p.x + 1.1, 0.45, p.z + 0.4)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addCartBase(on root: SCNNode) {
        if root.childNode(withName: "htCartBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.flowerCartBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCartShadow(on root: SCNNode) {
        if root.childNode(withName: "htCartShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCartShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.flowerCartShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishFlowerCartMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
