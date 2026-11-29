import SceneKit
import UIKit

/// Soft HT SoftBoxwood accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoxwoodLook3D {

    static func applyAll(on root: SCNNode) {
        addSbxBlooms(on: root)
        addSbxStems(on: root)
        addSbxLeaves(on: root)
        addSbxBees(on: root)
        addSbxDew(on: root)
        addSbxGrass(on: root)
        addSbxButterfly(on: root)
        addSbxStone(on: root)
        addSbxSoil(on: root)
        addSbxCloth(on: root)
        addSbxBase(on: root)
        addSbxShadow(on: root)
        polishSoftBoxwoodMaterials(on: root)
    }

    private static func addSbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoxwoodBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbxStems(on root: SCNNode) {
        if root.childNode(withName: "htSbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoxwoodStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoxwoodLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbxBees(on root: SCNNode) {
        if root.childNode(withName: "htSbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoxwoodBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbxDew(on root: SCNNode) {
        if root.childNode(withName: "htSbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoxwoodDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoxwoodGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoxwoodButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbxStone(on root: SCNNode) {
        if root.childNode(withName: "htSbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoxwoodStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoxwoodSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoxwoodCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbxBase(on root: SCNNode) {
        if root.childNode(withName: "htSbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoxwoodBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBoxwoodShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoxwoodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
