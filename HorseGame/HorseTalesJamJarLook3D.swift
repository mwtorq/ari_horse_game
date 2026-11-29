import SceneKit
import UIKit

/// Soft HT JamJar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJamJarLook3D {

    static func applyAll(on root: SCNNode) {
        addJamBody(on: root)
        addJamLid(on: root)
        addJamCloth(on: root)
        addJamSpoon(on: root)
        addJamBerries(on: root)
        addJamLabel(on: root)
        addJamShelf(on: root)
        addJamExtras(on: root)
        addJamBasket(on: root)
        addJamRibbon(on: root)
        addJamBase(on: root)
        addJamShadow(on: root)
        polishJamJarMaterials(on: root)
    }

    private static func addJamBody(on root: SCNNode) {
        if root.childNode(withName: "htJamBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamBody"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.jamJarBody()
        b.position = SCNVector3(p.x - 1.2, 0.18, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addJamLid(on root: SCNNode) {
        if root.childNode(withName: "htJamLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamLid"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.jamJarLid()
        l.position = SCNVector3(p.x - 1.2, 0.31, p.z - 1.0)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addJamCloth(on root: SCNNode) {
        if root.childNode(withName: "htJamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.jamJarCloth()
        c.position = SCNVector3(p.x - 1.2, 0.34, p.z - 1.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addJamSpoon(on root: SCNNode) {
        if root.childNode(withName: "htJamSpoon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamSpoon"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.jamJarSpoon()
        s.position = SCNVector3(p.x - 1.05, 0.25, p.z - 0.95)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addJamBerries(on root: SCNNode) {
        if root.childNode(withName: "htJamBerries", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamBerries"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let b = GeometryKit3D.jamJarBerry(index: i)
            b.position = SCNVector3(p.x - 1.4 + Float(i) * 0.08, 0.08, p.z - 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addJamLabel(on root: SCNNode) {
        if root.childNode(withName: "htJamLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamLabel"
        let p = WorldCoords3D.place(.frankGarden)
        let lab = GeometryKit3D.jamJarLabel()
        lab.position = SCNVector3(p.x - 1.2, 0.2, p.z - 0.9)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addJamShelf(on root: SCNNode) {
        if root.childNode(withName: "htJamShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamShelf"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.jamJarShelf()
        s.position = SCNVector3(p.x - 1.2, 0.05, p.z - 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addJamExtras(on root: SCNNode) {
        if root.childNode(withName: "htJamExtras", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamExtras"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let e = GeometryKit3D.jamJarExtra(index: i)
            e.position = SCNVector3(p.x - 1.5 + Float(i) * 0.25, 0.15, p.z - 1.15)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addJamBasket(on root: SCNNode) {
        if root.childNode(withName: "htJamBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamBasket"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.jamJarBasket()
        b.position = SCNVector3(p.x - 0.85, 0.1, p.z - 0.95)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addJamRibbon(on root: SCNNode) {
        if root.childNode(withName: "htJamRibbon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamRibbon"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.jamJarRibbon()
        r.position = SCNVector3(p.x - 1.2, 0.33, p.z - 1.0)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addJamBase(on root: SCNNode) {
        if root.childNode(withName: "htJamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.jamJarBase()
        b.position = SCNVector3(p.x - 1.2, 0.01, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addJamShadow(on root: SCNNode) {
        if root.childNode(withName: "htJamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJamShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.jamJarShadow()
        sh.position = SCNVector3(p.x - 1.2, 0.005, p.z - 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishJamJarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
