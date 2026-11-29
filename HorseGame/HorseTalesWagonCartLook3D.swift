import SceneKit
import UIKit

/// Soft HT WagonCart accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWagonCartLook3D {

    static func applyAll(on root: SCNNode) {
        addWagonBed(on: root)
        addWagonWheels(on: root)
        addWagonAxle(on: root)
        addWagonHandle(on: root)
        addWagonCrate(on: root)
        addWagonHay(on: root)
        addWagonSides(on: root)
        addWagonLantern(on: root)
        addWagonRope(on: root)
        addWagonBolts(on: root)
        addWagonBase(on: root)
        addWagonShadow(on: root)
        polishWagonCartMaterials(on: root)
    }

    private static func addWagonBed(on root: SCNNode) {
        if root.childNode(withName: "htWagonBed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonBed"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.wagonCartBed()
        b.position = SCNVector3(p.x - 2.0, 0.45, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWagonWheels(on root: SCNNode) {
        if root.childNode(withName: "htWagonWheels", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonWheels"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let w = GeometryKit3D.wagonCartWheel(index: i)
            w.position = SCNVector3(p.x - 2.0 + Float(i % 2) * 1.0 - 0.5, 0.28, p.z + 0.5 + Float(i / 2) * 0.8 - 0.4)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addWagonAxle(on root: SCNNode) {
        if root.childNode(withName: "htWagonAxle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonAxle"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let a = GeometryKit3D.wagonCartAxle()
            a.position = SCNVector3(p.x - 2.0, 0.28, p.z + 0.5 + Float(i) * 0.8 - 0.4)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addWagonHandle(on root: SCNNode) {
        if root.childNode(withName: "htWagonHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonHandle"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.wagonCartHandle()
        h.position = SCNVector3(p.x - 1.2, 0.6, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addWagonCrate(on root: SCNNode) {
        if root.childNode(withName: "htWagonCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonCrate"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.wagonCartCrate()
        c.position = SCNVector3(p.x - 2.2, 0.75, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWagonHay(on root: SCNNode) {
        if root.childNode(withName: "htWagonHay", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonHay"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.wagonCartHay()
        h.position = SCNVector3(p.x - 1.7, 0.75, p.z + 0.55)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addWagonSides(on root: SCNNode) {
        if root.childNode(withName: "htWagonSides", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonSides"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.wagonCartSide(index: i)
            s.position = SCNVector3(p.x - 2.0, 0.55, p.z + 0.5 + Float(i) * 0.85 - 0.42)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addWagonLantern(on root: SCNNode) {
        if root.childNode(withName: "htWagonLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonLantern"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.wagonCartLantern()
        l.position = SCNVector3(p.x - 1.4, 0.7, p.z + 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addWagonRope(on root: SCNNode) {
        if root.childNode(withName: "htWagonRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonRope"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.wagonCartRope()
        r.position = SCNVector3(p.x - 1.5, 0.55, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addWagonBolts(on root: SCNNode) {
        if root.childNode(withName: "htWagonBolts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonBolts"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let b = GeometryKit3D.wagonCartBolt(index: i)
            b.position = SCNVector3(p.x - 2.0 + Float(i % 2) * 0.5 - 0.25, 0.5, p.z + 0.5 + Float(i / 2) * 0.3 - 0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addWagonBase(on root: SCNNode) {
        if root.childNode(withName: "htWagonBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.wagonCartBase()
        b.position = SCNVector3(p.x - 2.0, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWagonShadow(on root: SCNNode) {
        if root.childNode(withName: "htWagonShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWagonShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.wagonCartShadow()
        sh.position = SCNVector3(p.x - 2.0, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWagonCartMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
