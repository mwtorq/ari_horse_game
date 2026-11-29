import SceneKit
import UIKit

/// Soft HT NestBox accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesNestBoxLook3D {

    static func applyAll(on root: SCNNode) {
        addBoxBody(on: root)
        addBoxHole(on: root)
        addBoxRoof(on: root)
        addBoxPole(on: root)
        addBoxPerch(on: root)
        addBoxHook(on: root)
        addBoxMoss(on: root)
        addBoxLeaves(on: root)
        addBoxBird(on: root)
        addBoxCloth(on: root)
        addBoxBase(on: root)
        addBoxShadow(on: root)
        polishNestBoxMaterials(on: root)
    }

    private static func addBoxBody(on root: SCNNode) {
        if root.childNode(withName: "htBoxBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxBody"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.nestBoxBody()
        b.position = SCNVector3(p.x - 0.7, 0.9, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBoxHole(on root: SCNNode) {
        if root.childNode(withName: "htBoxHole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxHole"
        let p = WorldCoords3D.place(.orchard)
        let h = GeometryKit3D.nestBoxHole()
        h.position = SCNVector3(p.x - 0.7, 0.9, p.z + 0.62)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addBoxRoof(on root: SCNNode) {
        if root.childNode(withName: "htBoxRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxRoof"
        let p = WorldCoords3D.place(.orchard)
        let r = GeometryKit3D.nestBoxRoof()
        r.position = SCNVector3(p.x - 0.7, 1.08, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addBoxPole(on root: SCNNode) {
        if root.childNode(withName: "htBoxPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxPole"
        let p = WorldCoords3D.place(.orchard)
        let p2 = GeometryKit3D.nestBoxPole()
        p2.position = SCNVector3(p.x - 0.7, 0.4, p.z + 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addBoxPerch(on root: SCNNode) {
        if root.childNode(withName: "htBoxPerch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxPerch"
        let p = WorldCoords3D.place(.orchard)
        let perch = GeometryKit3D.nestBoxPerch()
        perch.position = SCNVector3(p.x - 0.7, 0.82, p.z + 0.65)
        group.addChildNode(perch)
        root.addChildNode(group)
    }

    private static func addBoxHook(on root: SCNNode) {
        if root.childNode(withName: "htBoxHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxHook"
        let p = WorldCoords3D.place(.orchard)
        let h = GeometryKit3D.nestBoxHook()
        h.position = SCNVector3(p.x - 0.7, 1.15, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addBoxMoss(on root: SCNNode) {
        if root.childNode(withName: "htBoxMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxMoss"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let m = GeometryKit3D.nestBoxMoss(index: i)
            m.position = SCNVector3(p.x - 0.8 + Float(i) * 0.08, 1.05, p.z + 0.45)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addBoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let l = GeometryKit3D.nestBoxLeaf(index: i)
            l.position = SCNVector3(p.x - 0.6 + Float(i) * 0.08, 0.75, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addBoxBird(on root: SCNNode) {
        if root.childNode(withName: "htBoxBird", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxBird"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.nestBoxBird()
        b.position = SCNVector3(p.x - 0.65, 0.85, p.z + 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.nestBoxCloth()
        c.position = SCNVector3(p.x - 0.7, 0.05, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addBoxBase(on root: SCNNode) {
        if root.childNode(withName: "htBoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.nestBoxBase()
        b.position = SCNVector3(p.x - 0.7, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoxShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.nestBoxShadow()
        sh.position = SCNVector3(p.x - 0.7, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishNestBoxMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
