import SceneKit
import UIKit

/// Soft HT TeaPot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTeaPotLook3D {

    static func applyAll(on root: SCNNode) {
        addTeaBody(on: root)
        addTeaSpout(on: root)
        addTeaHandle(on: root)
        addTeaLid(on: root)
        addTeaCups(on: root)
        addTeaSaucers(on: root)
        addTeaSteam(on: root)
        addTeaTray(on: root)
        addTeaSugar(on: root)
        addTeaCloth(on: root)
        addTeaBase(on: root)
        addTeaShadow(on: root)
        polishTeaPotMaterials(on: root)
    }

    private static func addTeaBody(on root: SCNNode) {
        if root.childNode(withName: "htTeaBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.teaPotBody()
        b.position = SCNVector3(p.x - 0.3, 0.2, p.z - 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTeaSpout(on root: SCNNode) {
        if root.childNode(withName: "htTeaSpout", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaSpout"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.teaPotSpout()
        s.position = SCNVector3(p.x - 0.15, 0.22, p.z - 0.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTeaHandle(on root: SCNNode) {
        if root.childNode(withName: "htTeaHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaHandle"
        let p = WorldCoords3D.place(.house)
        let h = GeometryKit3D.teaPotHandle()
        h.position = SCNVector3(p.x - 0.45, 0.22, p.z - 0.8)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addTeaLid(on root: SCNNode) {
        if root.childNode(withName: "htTeaLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaLid"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.teaPotLid()
        l.position = SCNVector3(p.x - 0.3, 0.32, p.z - 0.8)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addTeaCups(on root: SCNNode) {
        if root.childNode(withName: "htTeaCups", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaCups"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let c = GeometryKit3D.teaPotCup(index: i)
            c.position = SCNVector3(p.x - 0.05 + Float(i) * 0.2, 0.12, p.z - 0.7)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addTeaSaucers(on root: SCNNode) {
        if root.childNode(withName: "htTeaSaucers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaSaucers"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let s = GeometryKit3D.teaPotSaucer(index: i)
            s.position = SCNVector3(p.x - 0.05 + Float(i) * 0.2, 0.07, p.z - 0.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTeaSteam(on root: SCNNode) {
        if root.childNode(withName: "htTeaSteam", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaSteam"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.teaPotSteam(index: i)
            s.position = SCNVector3(p.x - 0.32 + Float(i) * 0.04, 0.42 + Float(i) * 0.03, p.z - 0.8)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTeaTray(on root: SCNNode) {
        if root.childNode(withName: "htTeaTray", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaTray"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.teaPotTray()
        t.position = SCNVector3(p.x - 0.2, 0.04, p.z - 0.75)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTeaSugar(on root: SCNNode) {
        if root.childNode(withName: "htTeaSugar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaSugar"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.teaPotSugar()
        s.position = SCNVector3(p.x + 0.1, 0.1, p.z - 0.85)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTeaCloth(on root: SCNNode) {
        if root.childNode(withName: "htTeaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.teaPotCloth()
        c.position = SCNVector3(p.x - 0.2, 0.06, p.z - 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTeaBase(on root: SCNNode) {
        if root.childNode(withName: "htTeaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.teaPotBase()
        b.position = SCNVector3(p.x - 0.2, 0.01, p.z - 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTeaShadow(on root: SCNNode) {
        if root.childNode(withName: "htTeaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTeaShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.teaPotShadow()
        sh.position = SCNVector3(p.x - 0.2, 0.005, p.z - 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishTeaPotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
