import SceneKit
import UIKit

/// Soft HT SoftPlum accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlumLook3D {

    static func applyAll(on root: SCNNode) {
        addSlmBlooms(on: root)
        addSlmStems(on: root)
        addSlmLeaves(on: root)
        addSlmBees(on: root)
        addSlmDew(on: root)
        addSlmGrass(on: root)
        addSlmButterfly(on: root)
        addSlmStone(on: root)
        addSlmSoil(on: root)
        addSlmCloth(on: root)
        addSlmBase(on: root)
        addSlmShadow(on: root)
        polishSoftPlumMaterials(on: root)
    }

    private static func addSlmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlumBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlmStems(on root: SCNNode) {
        if root.childNode(withName: "htSlmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlumStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlumLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlmBees(on root: SCNNode) {
        if root.childNode(withName: "htSlmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlumBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlmDew(on root: SCNNode) {
        if root.childNode(withName: "htSlmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlumDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlmGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlumGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlumButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlmStone(on root: SCNNode) {
        if root.childNode(withName: "htSlmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlumStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlmSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlumSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlmCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlumCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlmBase(on root: SCNNode) {
        if root.childNode(withName: "htSlmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlumBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlmShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlumShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlumMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
