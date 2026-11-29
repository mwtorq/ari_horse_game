import SceneKit
import UIKit

/// Soft HT SoftAlpineClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpineClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSaoBlooms(on: root)
        addSaoStems(on: root)
        addSaoLeaves(on: root)
        addSaoBees(on: root)
        addSaoDew(on: root)
        addSaoGrass(on: root)
        addSaoButterfly(on: root)
        addSaoStone(on: root)
        addSaoSoil(on: root)
        addSaoCloth(on: root)
        addSaoBase(on: root)
        addSaoShadow(on: root)
        polishSoftAlpineClubCrestMaterials(on: root)
    }

    private static func addSaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpineClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaoStems(on root: SCNNode) {
        if root.childNode(withName: "htSaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpineClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpineClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSaoBees(on root: SCNNode) {
        if root.childNode(withName: "htSaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpineClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaoDew(on root: SCNNode) {
        if root.childNode(withName: "htSaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpineClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpineClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpineClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSaoStone(on root: SCNNode) {
        if root.childNode(withName: "htSaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpineClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlpineClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlpineClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaoBase(on root: SCNNode) {
        if root.childNode(withName: "htSaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlpineClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSaoShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAlpineClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpineClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
