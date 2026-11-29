import SceneKit
import UIKit

/// Soft HT HoneyJar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHoneyJarLook3D {

    static func applyAll(on root: SCNNode) {
        addHoneyBody(on: root)
        addHoneyLid(on: root)
        addHoneyDipper(on: root)
        addHoneyDrip(on: root)
        addHoneyComb(on: root)
        addHoneyBees(on: root)
        addHoneyShelf(on: root)
        addHoneyLabel(on: root)
        addHoneySpoon(on: root)
        addHoneyCloth(on: root)
        addHoneyBase(on: root)
        addHoneyShadow(on: root)
        polishHoneyJarMaterials(on: root)
    }

    private static func addHoneyBody(on root: SCNNode) {
        if root.childNode(withName: "htHoneyBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyBody"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.honeyJarBody()
        b.position = SCNVector3(p.x + 1.0, 0.2, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addHoneyLid(on root: SCNNode) {
        if root.childNode(withName: "htHoneyLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyLid"
        let p = WorldCoords3D.place(.orchard)
        let l = GeometryKit3D.honeyJarLid()
        l.position = SCNVector3(p.x + 1.0, 0.36, p.z - 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addHoneyDipper(on root: SCNNode) {
        if root.childNode(withName: "htHoneyDipper", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyDipper"
        let p = WorldCoords3D.place(.orchard)
        let d = GeometryKit3D.honeyJarDipper()
        d.position = SCNVector3(p.x + 1.15, 0.35, p.z - 0.45)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addHoneyDrip(on root: SCNNode) {
        if root.childNode(withName: "htHoneyDrip", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyDrip"
        let p = WorldCoords3D.place(.orchard)
        let d = GeometryKit3D.honeyJarDrip()
        d.position = SCNVector3(p.x + 1.1, 0.15, p.z - 0.4)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addHoneyComb(on root: SCNNode) {
        if root.childNode(withName: "htHoneyComb", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyComb"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.honeyJarComb()
        c.position = SCNVector3(p.x + 0.75, 0.12, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addHoneyBees(on root: SCNNode) {
        if root.childNode(withName: "htHoneyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.honeyJarBee(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.5 + Float(i) * 0.05, p.z - 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addHoneyShelf(on root: SCNNode) {
        if root.childNode(withName: "htHoneyShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyShelf"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.honeyJarShelf()
        s.position = SCNVector3(p.x + 1.0, 0.05, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addHoneyLabel(on root: SCNNode) {
        if root.childNode(withName: "htHoneyLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyLabel"
        let p = WorldCoords3D.place(.orchard)
        let lab = GeometryKit3D.honeyJarLabel()
        lab.position = SCNVector3(p.x + 1.0, 0.22, p.z - 0.38)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addHoneySpoon(on root: SCNNode) {
        if root.childNode(withName: "htHoneySpoon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneySpoon"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.honeyJarSpoon()
        s.position = SCNVector3(p.x + 1.25, 0.2, p.z - 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addHoneyCloth(on root: SCNNode) {
        if root.childNode(withName: "htHoneyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.honeyJarCloth()
        c.position = SCNVector3(p.x + 1.0, 0.08, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addHoneyBase(on root: SCNNode) {
        if root.childNode(withName: "htHoneyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.honeyJarBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addHoneyShadow(on root: SCNNode) {
        if root.childNode(withName: "htHoneyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoneyShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.honeyJarShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishHoneyJarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
