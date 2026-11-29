import SceneKit
import UIKit

/// Soft HT SoftEuonymus accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEuonymusLook3D {

    static func applyAll(on root: SCNNode) {
        addSeuBlooms(on: root)
        addSeuStems(on: root)
        addSeuLeaves(on: root)
        addSeuBees(on: root)
        addSeuDew(on: root)
        addSeuGrass(on: root)
        addSeuButterfly(on: root)
        addSeuStone(on: root)
        addSeuSoil(on: root)
        addSeuCloth(on: root)
        addSeuBase(on: root)
        addSeuShadow(on: root)
        polishSoftEuonymusMaterials(on: root)
    }

    private static func addSeuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSeuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEuonymusBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeuStems(on root: SCNNode) {
        if root.childNode(withName: "htSeuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEuonymusStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSeuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSeuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEuonymusLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSeuBees(on root: SCNNode) {
        if root.childNode(withName: "htSeuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEuonymusBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeuDew(on root: SCNNode) {
        if root.childNode(withName: "htSeuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEuonymusDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSeuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSeuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEuonymusGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSeuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSeuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEuonymusButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSeuStone(on root: SCNNode) {
        if root.childNode(withName: "htSeuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEuonymusStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSeuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSeuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuonymusSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSeuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuonymusCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeuBase(on root: SCNNode) {
        if root.childNode(withName: "htSeuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuonymusBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSeuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSeuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuonymusShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEuonymusMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
