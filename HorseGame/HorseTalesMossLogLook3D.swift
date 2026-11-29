import SceneKit
import UIKit

/// Soft HT MossLog accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMossLogLook3D {

    static func applyAll(on root: SCNNode) {
        addLogBody(on: root)
        addLogMoss(on: root)
        addLogShrooms(on: root)
        addLogFerns(on: root)
        addLogStones(on: root)
        addLogRoots(on: root)
        addLogBugs(on: root)
        addLogLeaves(on: root)
        addLogDew(on: root)
        addLogCloth(on: root)
        addLogBase(on: root)
        addLogShadow(on: root)
        polishMossLogMaterials(on: root)
    }

    private static func addLogBody(on root: SCNNode) {
        if root.childNode(withName: "htLogBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogBody"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mossLogBody()
        b.position = SCNVector3(p.x + 1.0, 0.15, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLogMoss(on root: SCNNode) {
        if root.childNode(withName: "htLogMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let m = GeometryKit3D.mossLogMoss(index: i)
            m.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.28, p.z - 0.4)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addLogShrooms(on root: SCNNode) {
        if root.childNode(withName: "htLogShrooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogShrooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.mossLogMushroom(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.15, 0.25, p.z - 0.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLogFerns(on root: SCNNode) {
        if root.childNode(withName: "htLogFerns", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogFerns"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.mossLogFern(index: i)
            f.position = SCNVector3(p.x + 0.8 + Float(i) * 0.15, 0.35, p.z - 0.5)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addLogStones(on root: SCNNode) {
        if root.childNode(withName: "htLogStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogStones"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.mossLogStone(index: i)
            s.position = SCNVector3(p.x + 0.7 + Float(i) * 0.2, 0.08, p.z - 0.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLogRoots(on root: SCNNode) {
        if root.childNode(withName: "htLogRoots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogRoots"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let r = GeometryKit3D.mossLogRoot(index: i)
            r.position = SCNVector3(p.x + 0.7 + Float(i) * 0.5, 0.1, p.z - 0.4)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addLogBugs(on root: SCNNode) {
        if root.childNode(withName: "htLogBugs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogBugs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.mossLogBug(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.22, p.z - 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addLogLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLogLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let l = GeometryKit3D.mossLogLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.12, p.z - 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addLogDew(on root: SCNNode) {
        if root.childNode(withName: "htLogDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.mossLogDew(index: i)
            d.position = SCNVector3(p.x + 0.8 + Float(i) * 0.1, 0.3, p.z - 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addLogCloth(on root: SCNNode) {
        if root.childNode(withName: "htLogCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.mossLogCloth()
        c.position = SCNVector3(p.x + 1.0, 0.05, p.z - 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addLogBase(on root: SCNNode) {
        if root.childNode(withName: "htLogBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mossLogBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLogShadow(on root: SCNNode) {
        if root.childNode(withName: "htLogShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLogShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.mossLogShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z - 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMossLogMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
