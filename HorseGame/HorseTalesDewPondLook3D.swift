import SceneKit
import UIKit

/// Soft HT DewPond accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDewPondLook3D {

    static func applyAll(on root: SCNNode) {
        addPondWater(on: root)
        addPondRim(on: root)
        addPondLilies(on: root)
        addPondReeds(on: root)
        addPondDew(on: root)
        addPondFrog(on: root)
        addPondStones(on: root)
        addPondMoss(on: root)
        addPondRipples(on: root)
        addPondCloth(on: root)
        addPondBase(on: root)
        addPondShadow(on: root)
        polishDewPondMaterials(on: root)
    }

    private static func addPondWater(on root: SCNNode) {
        if root.childNode(withName: "htPondWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondWater"
        let p = WorldCoords3D.place(.forest)
        let w = GeometryKit3D.dewPondWater()
        w.position = SCNVector3(p.x + 0.6, 0.05, p.z + 0.4)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addPondRim(on root: SCNNode) {
        if root.childNode(withName: "htPondRim", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondRim"
        let p = WorldCoords3D.place(.forest)
        let r = GeometryKit3D.dewPondRim()
        r.position = SCNVector3(p.x + 0.6, 0.05, p.z + 0.4)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addPondLilies(on root: SCNNode) {
        if root.childNode(withName: "htPondLilies", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondLilies"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let l = GeometryKit3D.dewPondLily(index: i)
            let a = Float(i) * 1.4
            l.position = SCNVector3(p.x + 0.6 + cos(a) * 0.25, 0.08, p.z + 0.4 + sin(a) * 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addPondReeds(on root: SCNNode) {
        if root.childNode(withName: "htPondReeds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondReeds"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let r = GeometryKit3D.dewPondReed(index: i)
            r.position = SCNVector3(p.x + 0.3 + Float(i) * 0.1, 0.25, p.z + 0.7)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addPondDew(on root: SCNNode) {
        if root.childNode(withName: "htPondDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let d = GeometryKit3D.dewPondDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.12, p.z + 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addPondFrog(on root: SCNNode) {
        if root.childNode(withName: "htPondFrog", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondFrog"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.dewPondFrog()
        f.position = SCNVector3(p.x + 0.75, 0.1, p.z + 0.55)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPondStones(on root: SCNNode) {
        if root.childNode(withName: "htPondStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondStones"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let s = GeometryKit3D.dewPondStone(index: i)
            s.position = SCNVector3(p.x + 0.25 + Float(i) * 0.2, 0.06, p.z + 0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPondMoss(on root: SCNNode) {
        if root.childNode(withName: "htPondMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.dewPondMoss(index: i)
            m.position = SCNVector3(p.x + 0.35 + Float(i) * 0.15, 0.08, p.z + 0.65)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addPondRipples(on root: SCNNode) {
        if root.childNode(withName: "htPondRipples", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondRipples"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let r = GeometryKit3D.dewPondRipple(index: i)
            r.position = SCNVector3(p.x + 0.6, 0.07, p.z + 0.4)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addPondCloth(on root: SCNNode) {
        if root.childNode(withName: "htPondCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.dewPondCloth()
        c.position = SCNVector3(p.x + 0.9, 0.04, p.z + 0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPondBase(on root: SCNNode) {
        if root.childNode(withName: "htPondBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.dewPondBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPondShadow(on root: SCNNode) {
        if root.childNode(withName: "htPondShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPondShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.dewPondShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishDewPondMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
