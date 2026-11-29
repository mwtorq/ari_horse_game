import SceneKit
import UIKit

/// Soft HT SoftVanillaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVanillaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVaoBlooms(on: root)
        addVaoStems(on: root)
        addVaoLeaves(on: root)
        addVaoBees(on: root)
        addVaoDew(on: root)
        addVaoGrass(on: root)
        addVaoButterfly(on: root)
        addVaoStone(on: root)
        addVaoSoil(on: root)
        addVaoCloth(on: root)
        addVaoBase(on: root)
        addVaoShadow(on: root)
        polishSoftVanillaCrestMaterials(on: root)
    }

    private static func addVaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVanillaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaoStems(on root: SCNNode) {
        if root.childNode(withName: "htVaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVanillaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVanillaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVaoBees(on root: SCNNode) {
        if root.childNode(withName: "htVaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVanillaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaoDew(on root: SCNNode) {
        if root.childNode(withName: "htVaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVanillaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htVaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVanillaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVanillaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVaoStone(on root: SCNNode) {
        if root.childNode(withName: "htVaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVanillaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htVaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htVaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaoBase(on root: SCNNode) {
        if root.childNode(withName: "htVaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htVaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVaoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVanillaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVanillaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
