import SceneKit
import UIKit

/// Soft HT SoftSpeltCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeltCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpeBlooms(on: root)
        addSpeStems(on: root)
        addSpeLeaves(on: root)
        addSpeBees(on: root)
        addSpeDew(on: root)
        addSpeGrass(on: root)
        addSpeButterfly(on: root)
        addSpeStone(on: root)
        addSpeSoil(on: root)
        addSpeCloth(on: root)
        addSpeBase(on: root)
        addSpeShadow(on: root)
        polishSoftSpeltCrestMaterials(on: root)
    }

    private static func addSpeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeltCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpeStems(on root: SCNNode) {
        if root.childNode(withName: "htSpeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeltCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeltCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpeBees(on root: SCNNode) {
        if root.childNode(withName: "htSpeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeltCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpeDew(on root: SCNNode) {
        if root.childNode(withName: "htSpeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeltCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeltCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeltCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpeStone(on root: SCNNode) {
        if root.childNode(withName: "htSpeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeltCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpeBase(on root: SCNNode) {
        if root.childNode(withName: "htSpeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpeltCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeltCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
