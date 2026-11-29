import SceneKit
import UIKit

/// Soft HT PergolaExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPergolaExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addPergolaPosts(on: root)
        addPergolaBeams(on: root)
        addPergolaRafters(on: root)
        addPergolaVines(on: root)
        addPergolaBlooms(on: root)
        addPergolaTable(on: root)
        addPergolaChairs(on: root)
        addPergolaLantern(on: root)
        addPergolaRug(on: root)
        addPergolaPots(on: root)
        addPergolaBase(on: root)
        addPergolaShadow(on: root)
        polishPergolaExpandMaterials(on: root)
    }

    private static func addPergolaPosts(on root: SCNNode) {
        if root.childNode(withName: "htPergolaPosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaPosts"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let post = GeometryKit3D.pergolaExpandPost(index: i)
            post.position = SCNVector3(p.x + Float(i % 2) * 2.2 - 1.1, 1.0, p.z - 2.5 + Float(i / 2) * 1.6)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addPergolaBeams(on root: SCNNode) {
        if root.childNode(withName: "htPergolaBeams", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaBeams"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.pergolaExpandBeam(index: i)
            b.position = SCNVector3(p.x, 2.0, p.z - 2.5 + Float(i) * 1.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addPergolaRafters(on root: SCNNode) {
        if root.childNode(withName: "htPergolaRafters", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaRafters"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let r = GeometryKit3D.pergolaExpandRafter(index: i)
            r.position = SCNVector3(p.x - 1.0 + Float(i) * 0.5, 2.05, p.z - 1.7)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addPergolaVines(on root: SCNNode) {
        if root.childNode(withName: "htPergolaVines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaVines"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let v = GeometryKit3D.pergolaExpandVine(index: i)
            v.position = SCNVector3(p.x - 0.9 + Float(i) * 0.35, 1.5, p.z - 2.4)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addPergolaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPergolaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let bl = GeometryKit3D.pergolaExpandBloom(index: i)
            bl.position = SCNVector3(p.x - 0.8 + Float(i) * 0.4, 1.7, p.z - 2.35)
            group.addChildNode(bl)
        }
        root.addChildNode(group)
    }

    private static func addPergolaTable(on root: SCNNode) {
        if root.childNode(withName: "htPergolaTable", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaTable"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.pergolaExpandTable()
        t.position = SCNVector3(p.x, 0, p.z - 1.7)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addPergolaChairs(on root: SCNNode) {
        if root.childNode(withName: "htPergolaChairs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaChairs"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let c = GeometryKit3D.pergolaExpandChair(index: i)
            c.position = SCNVector3(p.x + Float(i) * 0.9 - 0.45, 0, p.z - 1.3)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addPergolaLantern(on root: SCNNode) {
        if root.childNode(withName: "htPergolaLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaLantern"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.pergolaExpandLantern()
        l.position = SCNVector3(p.x, 1.7, p.z - 1.7)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPergolaRug(on root: SCNNode) {
        if root.childNode(withName: "htPergolaRug", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaRug"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.pergolaExpandRug()
        r.position = SCNVector3(p.x, 0.03, p.z - 1.7)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addPergolaPots(on root: SCNNode) {
        if root.childNode(withName: "htPergolaPots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaPots"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let pot = GeometryKit3D.pergolaExpandPot(index: i)
            pot.position = SCNVector3(p.x + Float(i) * 2.4 - 1.2, 0.11, p.z - 2.5)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addPergolaBase(on root: SCNNode) {
        if root.childNode(withName: "htPergolaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.pergolaExpandBase()
        b.position = SCNVector3(p.x, 0.02, p.z - 1.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPergolaShadow(on root: SCNNode) {
        if root.childNode(withName: "htPergolaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPergolaShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.pergolaExpandShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z - 1.7)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPergolaExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
