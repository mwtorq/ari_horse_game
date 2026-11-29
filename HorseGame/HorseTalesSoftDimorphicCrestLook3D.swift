import SceneKit
import UIKit

/// Soft HT SoftDimorphicCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDimorphicCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXewBlooms(on: root)
        addXewStems(on: root)
        addXewLeaves(on: root)
        addXewBees(on: root)
        addXewDew(on: root)
        addXewGrass(on: root)
        addXewButterfly(on: root)
        addXewStone(on: root)
        addXewSoil(on: root)
        addXewCloth(on: root)
        addXewBase(on: root)
        addXewShadow(on: root)
        polishSoftDimorphicCrestMaterials(on: root)
    }

    private static func addXewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDimorphicCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXewStems(on root: SCNNode) {
        if root.childNode(withName: "htXewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDimorphicCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDimorphicCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXewBees(on root: SCNNode) {
        if root.childNode(withName: "htXewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDimorphicCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXewDew(on root: SCNNode) {
        if root.childNode(withName: "htXewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDimorphicCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXewGrass(on root: SCNNode) {
        if root.childNode(withName: "htXewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDimorphicCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDimorphicCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXewStone(on root: SCNNode) {
        if root.childNode(withName: "htXewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDimorphicCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXewSoil(on root: SCNNode) {
        if root.childNode(withName: "htXewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDimorphicCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXewCloth(on root: SCNNode) {
        if root.childNode(withName: "htXewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDimorphicCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXewBase(on root: SCNNode) {
        if root.childNode(withName: "htXewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDimorphicCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXewShadow(on root: SCNNode) {
        if root.childNode(withName: "htXewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXewShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDimorphicCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDimorphicCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
