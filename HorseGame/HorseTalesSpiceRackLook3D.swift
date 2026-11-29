import SceneKit
import UIKit

/// Soft HT SpiceRack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSpiceRackLook3D {

    static func applyAll(on root: SCNNode) {
        addSpiceShelf(on: root)
        addSpiceJars(on: root)
        addSpiceLids(on: root)
        addSpiceLabels(on: root)
        addSpiceBack(on: root)
        addSpiceHooks(on: root)
        addSpiceSpoon(on: root)
        addSpiceMortar(on: root)
        addSpicePestle(on: root)
        addSpiceCloth(on: root)
        addSpiceBase(on: root)
        addSpiceShadow(on: root)
        polishSpiceRackMaterials(on: root)
    }

    private static func addSpiceShelf(on root: SCNNode) {
        if root.childNode(withName: "htSpiceShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceShelf"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.spiceRackShelf()
        s.position = SCNVector3(p.x - 0.4, 0.45, p.z + 0.7)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSpiceJars(on root: SCNNode) {
        if root.childNode(withName: "htSpiceJars", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceJars"
        let p = WorldCoords3D.place(.house)
        for i in 0..<6 {
            let j = GeometryKit3D.spiceRackJar(index: i)
            j.position = SCNVector3(p.x - 0.65 + Float(i) * 0.1, 0.55, p.z + 0.7)
            group.addChildNode(j)
        }
        root.addChildNode(group)
    }

    private static func addSpiceLids(on root: SCNNode) {
        if root.childNode(withName: "htSpiceLids", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceLids"
        let p = WorldCoords3D.place(.house)
        for i in 0..<6 {
            let l = GeometryKit3D.spiceRackLid(index: i)
            l.position = SCNVector3(p.x - 0.65 + Float(i) * 0.1, 0.62, p.z + 0.7)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addSpiceLabels(on root: SCNNode) {
        if root.childNode(withName: "htSpiceLabels", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceLabels"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let lab = GeometryKit3D.spiceRackLabel(index: i)
            lab.position = SCNVector3(p.x - 0.55 + Float(i) * 0.15, 0.55, p.z + 0.82)
            group.addChildNode(lab)
        }
        root.addChildNode(group)
    }

    private static func addSpiceBack(on root: SCNNode) {
        if root.childNode(withName: "htSpiceBack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceBack"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.spiceRackBack()
        b.position = SCNVector3(p.x - 0.4, 0.55, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSpiceHooks(on root: SCNNode) {
        if root.childNode(withName: "htSpiceHooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceHooks"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let h = GeometryKit3D.spiceRackHook(index: i)
            h.position = SCNVector3(p.x - 0.55 + Float(i) * 0.15, 0.35, p.z + 0.7)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addSpiceSpoon(on root: SCNNode) {
        if root.childNode(withName: "htSpiceSpoon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceSpoon"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.spiceRackSpoon()
        s.position = SCNVector3(p.x - 0.2, 0.5, p.z + 0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSpiceMortar(on root: SCNNode) {
        if root.childNode(withName: "htSpiceMortar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceMortar"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.spiceRackMortar()
        m.position = SCNVector3(p.x - 0.15, 0.12, p.z + 0.75)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addSpicePestle(on root: SCNNode) {
        if root.childNode(withName: "htSpicePestle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpicePestle"
        let p = WorldCoords3D.place(.house)
        let p2 = GeometryKit3D.spiceRackPestle()
        p2.position = SCNVector3(p.x - 0.1, 0.18, p.z + 0.75)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addSpiceCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpiceCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.spiceRackCloth()
        c.position = SCNVector3(p.x - 0.4, 0.08, p.z + 0.7)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addSpiceBase(on root: SCNNode) {
        if root.childNode(withName: "htSpiceBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.spiceRackBase()
        b.position = SCNVector3(p.x - 0.4, 0.01, p.z + 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSpiceShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpiceShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpiceShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.spiceRackShadow()
        sh.position = SCNVector3(p.x - 0.4, 0.005, p.z + 0.7)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishSpiceRackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
