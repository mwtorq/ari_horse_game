import SceneKit
import UIKit

/// Soft HT SoftTreeLycopodCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeLycopodCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXaoBlooms(on: root)
        addXaoStems(on: root)
        addXaoLeaves(on: root)
        addXaoBees(on: root)
        addXaoDew(on: root)
        addXaoGrass(on: root)
        addXaoButterfly(on: root)
        addXaoStone(on: root)
        addXaoSoil(on: root)
        addXaoCloth(on: root)
        addXaoBase(on: root)
        addXaoShadow(on: root)
        polishSoftTreeLycopodCrestMaterials(on: root)
    }

    private static func addXaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeLycopodCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaoStems(on root: SCNNode) {
        if root.childNode(withName: "htXaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeLycopodCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeLycopodCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXaoBees(on root: SCNNode) {
        if root.childNode(withName: "htXaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeLycopodCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaoDew(on root: SCNNode) {
        if root.childNode(withName: "htXaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeLycopodCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htXaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeLycopodCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeLycopodCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaoStone(on root: SCNNode) {
        if root.childNode(withName: "htXaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeLycopodCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htXaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreeLycopodCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htXaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreeLycopodCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaoBase(on root: SCNNode) {
        if root.childNode(withName: "htXaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreeLycopodCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htXaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTreeLycopodCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeLycopodCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
