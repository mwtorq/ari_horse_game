import SceneKit
import UIKit

/// Soft HT SoftCedarClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCedarClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPaoBlooms(on: root)
        addPaoStems(on: root)
        addPaoLeaves(on: root)
        addPaoBees(on: root)
        addPaoDew(on: root)
        addPaoGrass(on: root)
        addPaoButterfly(on: root)
        addPaoStone(on: root)
        addPaoSoil(on: root)
        addPaoCloth(on: root)
        addPaoBase(on: root)
        addPaoShadow(on: root)
        polishSoftCedarClubCrestMaterials(on: root)
    }

    private static func addPaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCedarClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaoStems(on root: SCNNode) {
        if root.childNode(withName: "htPaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCedarClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCedarClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPaoBees(on root: SCNNode) {
        if root.childNode(withName: "htPaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCedarClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaoDew(on root: SCNNode) {
        if root.childNode(withName: "htPaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCedarClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htPaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCedarClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCedarClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaoStone(on root: SCNNode) {
        if root.childNode(withName: "htPaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCedarClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htPaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htPaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaoBase(on root: SCNNode) {
        if root.childNode(withName: "htPaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCedarClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
