import SceneKit
import UIKit

/// Soft HT Driftwood accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDriftwoodLook3D {

    static func applyAll(on root: SCNNode) {
        addDriftLog(on: root)
        addDriftBranches(on: root)
        addDriftKnots(on: root)
        addDriftSand(on: root)
        addDriftShells(on: root)
        addDriftWeed(on: root)
        addDriftBarnacles(on: root)
        addDriftCrab(on: root)
        addDriftRope(on: root)
        addDriftCloth(on: root)
        addDriftBase(on: root)
        addDriftShadow(on: root)
        polishDriftwoodMaterials(on: root)
    }

    private static func addDriftLog(on root: SCNNode) {
        if root.childNode(withName: "htDriftLog", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftLog"
        let p = WorldCoords3D.place(.beach)
        let l = GeometryKit3D.driftwoodLog()
        l.position = SCNVector3(p.x + 0.8, 0.15, p.z + 0.3)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addDriftBranches(on root: SCNNode) {
        if root.childNode(withName: "htDriftBranches", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftBranches"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.driftwoodBranch(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.25, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addDriftKnots(on root: SCNNode) {
        if root.childNode(withName: "htDriftKnots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftKnots"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let k = GeometryKit3D.driftwoodKnot(index: i)
            k.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.2, p.z + 0.25)
            group.addChildNode(k)
        }
        root.addChildNode(group)
    }

    private static func addDriftSand(on root: SCNNode) {
        if root.childNode(withName: "htDriftSand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftSand"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let s = GeometryKit3D.driftwoodSand(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.15, 0.04, p.z + 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addDriftShells(on root: SCNNode) {
        if root.childNode(withName: "htDriftShells", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftShells"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let s = GeometryKit3D.driftwoodShell(index: i)
            s.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.08, p.z + 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addDriftWeed(on root: SCNNode) {
        if root.childNode(withName: "htDriftWeed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftWeed"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let w = GeometryKit3D.driftwoodSeaweed(index: i)
            w.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.15, p.z + 0.2)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addDriftBarnacles(on root: SCNNode) {
        if root.childNode(withName: "htDriftBarnacles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftBarnacles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let b = GeometryKit3D.driftwoodBarnacle(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.22, p.z + 0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addDriftCrab(on root: SCNNode) {
        if root.childNode(withName: "htDriftCrab", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftCrab"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.driftwoodCrab()
        c.position = SCNVector3(p.x + 1.1, 0.08, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addDriftRope(on root: SCNNode) {
        if root.childNode(withName: "htDriftRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftRope"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.driftwoodRope()
        r.position = SCNVector3(p.x + 0.7, 0.18, p.z + 0.4)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addDriftCloth(on root: SCNNode) {
        if root.childNode(withName: "htDriftCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.driftwoodCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addDriftBase(on root: SCNNode) {
        if root.childNode(withName: "htDriftBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.driftwoodBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addDriftShadow(on root: SCNNode) {
        if root.childNode(withName: "htDriftShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDriftShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.driftwoodShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishDriftwoodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
