import SceneKit
import UIKit

/// Soft HT stepping stones accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSteppingStonesLook3D {

    static func applyAll(on root: SCNNode) {
        addStones(on: root)
        addMoss(on: root)
        addRipples(on: root)
        addFerns(on: root)
        addLily(on: root)
        addFrog(on: root)
        addBank(on: root)
        addBridge(on: root)
        addLantern(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishSteppingStonesMaterials(on: root)
    }

    private static func addStones(on root: SCNNode) {
        if root.childNode(withName: "htStepStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepStones"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let s = GeometryKit3D.steppingStonesStone(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.5, 0.05, p.z + 1.0 + Float(i % 2) * 0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htStepMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let m = GeometryKit3D.steppingStonesMoss(index: i)
            m.position = SCNVector3(p.x + 0.6 + Float(i) * 0.55, 0.12, p.z + 1.0)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addRipples(on root: SCNNode) {
        if root.childNode(withName: "htStepRipples", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepRipples"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let r = GeometryKit3D.steppingStonesRipple(index: i)
            r.position = SCNVector3(p.x + 1.0 + Float(i) * 0.7, 0.02, p.z + 1.0)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addFerns(on root: SCNNode) {
        if root.childNode(withName: "htStepFerns", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepFerns"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let f = GeometryKit3D.steppingStonesFern(index: i)
            f.position = SCNVector3(p.x + 0.3 + Float(i) * 0.6, 0, p.z + 0.6)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addLily(on root: SCNNode) {
        if root.childNode(withName: "htStepLily", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepLily"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let l = GeometryKit3D.steppingStonesLily(index: i)
            l.position = SCNVector3(p.x + 1.5 + Float(i) * 0.8, 0.03, p.z + 1.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addFrog(on root: SCNNode) {
        if root.childNode(withName: "htStepFrog", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepFrog"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.steppingStonesFrog()
        f.position = SCNVector3(p.x + 1.5, 0.15, p.z + 1.0)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addBank(on root: SCNNode) {
        if root.childNode(withName: "htStepBank", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepBank"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.steppingStonesBank()
        b.position = SCNVector3(p.x + 1.5, 0, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addBridge(on root: SCNNode) {
        if root.childNode(withName: "htStepBridge", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepBridge"
        let p = WorldCoords3D.place(.forest)
        let br = GeometryKit3D.steppingStonesBridge()
        br.position = SCNVector3(p.x + 3.5, 0.1, p.z + 1.0)
        group.addChildNode(br); root.addChildNode(group)
    }

    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htStepLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepLantern"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.steppingStonesLantern()
        l.position = SCNVector3(p.x + 0.3, 0.3, p.z + 1.2)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htStepPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepPath"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.steppingStonesPath(index: i)
            s.position = SCNVector3(p.x + 0.2 + Float(i) * 0.4, 0, p.z + 1.6)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htStepBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.steppingStonesBase()
        b.position = SCNVector3(p.x + 1.8, 0, p.z + 1.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htStepShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStepShadow"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.steppingStonesShadow()
        s.position = SCNVector3(p.x + 1.8, 0.01, p.z + 1.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishSteppingStonesMaterials(on root: SCNNode) {
        let prefixes = ["htStep"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.92 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
