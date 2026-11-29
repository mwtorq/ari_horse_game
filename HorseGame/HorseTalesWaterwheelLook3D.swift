import SceneKit
import UIKit

/// Soft HT Waterwheel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWaterwheelLook3D {

    static func applyAll(on root: SCNNode) {
        addWheelMain(on: root)
        addWheelPaddles(on: root)
        addWheelAxle(on: root)
        addWheelSupports(on: root)
        addWheelFlume(on: root)
        addWheelSplash(on: root)
        addWheelMill(on: root)
        addWheelRoof(on: root)
        addWheelGear(on: root)
        addWheelCreek(on: root)
        addWheelBase(on: root)
        addWheelShadow(on: root)
        polishWaterwheelMaterials(on: root)
    }

    private static func addWheelMain(on root: SCNNode) {
        if root.childNode(withName: "htWheelMain", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelMain"
        let p = WorldCoords3D.place(.well)
        let w = GeometryKit3D.waterwheelWheel()
        w.position = SCNVector3(p.x + 1.5, 0.9, p.z + 1.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addWheelPaddles(on root: SCNNode) {
        if root.childNode(withName: "htWheelPaddles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelPaddles"
        let p = WorldCoords3D.place(.well)
        for i in 0..<8 {
            let pad = GeometryKit3D.waterwheelPaddle(index: i)
            let a = Float(i) * (.pi * 2 / 8)
            pad.position = SCNVector3(p.x + 1.5 + cos(a) * 0.7, 0.9 + sin(a) * 0.7, p.z + 1.5)
            pad.eulerAngles.z = a
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    private static func addWheelAxle(on root: SCNNode) {
        if root.childNode(withName: "htWheelAxle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelAxle"
        let p = WorldCoords3D.place(.well)
        let a = GeometryKit3D.waterwheelAxle()
        a.position = SCNVector3(p.x + 1.5, 0.9, p.z + 1.5)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addWheelSupports(on root: SCNNode) {
        if root.childNode(withName: "htWheelSupports", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelSupports"
        let p = WorldCoords3D.place(.well)
        for i in 0..<2 {
            let s = GeometryKit3D.waterwheelSupport(index: i)
            s.position = SCNVector3(p.x + 1.5, 0.5, p.z + 1.0 + Float(i) * 1.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addWheelFlume(on root: SCNNode) {
        if root.childNode(withName: "htWheelFlume", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelFlume"
        let p = WorldCoords3D.place(.well)
        let f = GeometryKit3D.waterwheelFlume()
        f.position = SCNVector3(p.x + 1.5, 1.3, p.z + 0.6)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addWheelSplash(on root: SCNNode) {
        if root.childNode(withName: "htWheelSplash", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelSplash"
        let p = WorldCoords3D.place(.well)
        for i in 0..<3 {
            let s = GeometryKit3D.waterwheelSplash()
            s.position = SCNVector3(p.x + 1.3 + Float(i) * 0.1, 0.35, p.z + 1.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addWheelMill(on root: SCNNode) {
        if root.childNode(withName: "htWheelMill", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelMill"
        let p = WorldCoords3D.place(.well)
        let m = GeometryKit3D.waterwheelMillHouse()
        m.position = SCNVector3(p.x + 2.5, 0.45, p.z + 1.5)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addWheelRoof(on root: SCNNode) {
        if root.childNode(withName: "htWheelRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelRoof"
        let p = WorldCoords3D.place(.well)
        let r = GeometryKit3D.waterwheelRoof()
        r.position = SCNVector3(p.x + 2.5, 1.0, p.z + 1.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addWheelGear(on root: SCNNode) {
        if root.childNode(withName: "htWheelGear", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelGear"
        let p = WorldCoords3D.place(.well)
        let g = GeometryKit3D.waterwheelGear()
        g.position = SCNVector3(p.x + 2.0, 0.9, p.z + 1.5)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addWheelCreek(on root: SCNNode) {
        if root.childNode(withName: "htWheelCreek", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelCreek"
        let p = WorldCoords3D.place(.well)
        let c = GeometryKit3D.waterwheelCreek()
        c.position = SCNVector3(p.x + 1.5, 0.05, p.z + 1.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWheelBase(on root: SCNNode) {
        if root.childNode(withName: "htWheelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelBase"
        let p = WorldCoords3D.place(.well)
        let b = GeometryKit3D.waterwheelBase()
        b.position = SCNVector3(p.x + 1.8, 0.02, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWheelShadow(on root: SCNNode) {
        if root.childNode(withName: "htWheelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelShadow"
        let p = WorldCoords3D.place(.well)
        let sh = GeometryKit3D.waterwheelShadow()
        sh.position = SCNVector3(p.x + 1.8, 0.005, p.z + 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWaterwheelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
