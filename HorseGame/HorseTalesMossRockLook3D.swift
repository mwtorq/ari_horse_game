import SceneKit
import UIKit

/// Soft HT MossRock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMossRockLook3D {

    static func applyAll(on root: SCNNode) {
        addRockBody(on: root)
        addRockMoss(on: root)
        addRockLichen(on: root)
        addRockFerns(on: root)
        addRockDew(on: root)
        addRockPebbles(on: root)
        addRockShrooms(on: root)
        addRockRoots(on: root)
        addRockBugs(on: root)
        addRockCloth(on: root)
        addRockBase(on: root)
        addRockShadow(on: root)
        polishMossRockMaterials(on: root)
    }

    private static func addRockBody(on root: SCNNode) {
        if root.childNode(withName: "htRockBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockBody"
        let p = WorldCoords3D.place(.forest)
        let r = GeometryKit3D.mossRockBody()
        r.position = SCNVector3(p.x - 0.8, 0.2, p.z - 0.3)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addRockMoss(on root: SCNNode) {
        if root.childNode(withName: "htRockMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let m = GeometryKit3D.mossRockMoss(index: i)
            m.position = SCNVector3(p.x - 0.95 + Float(i) * 0.08, 0.35, p.z - 0.3 + Float(i % 2) * 0.1)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addRockLichen(on root: SCNNode) {
        if root.childNode(withName: "htRockLichen", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockLichen"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let l = GeometryKit3D.mossRockLichen(index: i)
            l.position = SCNVector3(p.x - 0.9 + Float(i) * 0.1, 0.28, p.z - 0.2)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addRockFerns(on root: SCNNode) {
        if root.childNode(withName: "htRockFerns", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockFerns"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.mossRockFern(index: i)
            f.position = SCNVector3(p.x - 0.7 + Float(i) * 0.12, 0.4, p.z - 0.4)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addRockDew(on root: SCNNode) {
        if root.childNode(withName: "htRockDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.mossRockDew(index: i)
            d.position = SCNVector3(p.x - 0.9 + Float(i) * 0.08, 0.38, p.z - 0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addRockPebbles(on root: SCNNode) {
        if root.childNode(withName: "htRockPebbles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockPebbles"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let pe = GeometryKit3D.mossRockPebble(index: i)
            pe.position = SCNVector3(p.x - 1.0 + Float(i) * 0.12, 0.06, p.z - 0.15)
            group.addChildNode(pe)
        }
        root.addChildNode(group)
    }

    private static func addRockShrooms(on root: SCNNode) {
        if root.childNode(withName: "htRockShrooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockShrooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let s = GeometryKit3D.mossRockMushroom(index: i)
            s.position = SCNVector3(p.x - 0.65 + Float(i) * 0.15, 0.25, p.z - 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addRockRoots(on root: SCNNode) {
        if root.childNode(withName: "htRockRoots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockRoots"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let r = GeometryKit3D.mossRockRoot(index: i)
            r.position = SCNVector3(p.x - 0.95 + Float(i) * 0.3, 0.1, p.z - 0.35)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addRockBugs(on root: SCNNode) {
        if root.childNode(withName: "htRockBugs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockBugs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.mossRockBug(index: i)
            b.position = SCNVector3(p.x - 0.85 + Float(i) * 0.08, 0.3, p.z - 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addRockCloth(on root: SCNNode) {
        if root.childNode(withName: "htRockCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.mossRockCloth()
        c.position = SCNVector3(p.x - 0.8, 0.04, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addRockBase(on root: SCNNode) {
        if root.childNode(withName: "htRockBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mossRockBase()
        b.position = SCNVector3(p.x - 0.8, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRockShadow(on root: SCNNode) {
        if root.childNode(withName: "htRockShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRockShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.mossRockShadow()
        sh.position = SCNVector3(p.x - 0.8, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMossRockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
