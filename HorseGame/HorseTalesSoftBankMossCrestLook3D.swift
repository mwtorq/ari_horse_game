import SceneKit
import UIKit

/// Soft HT SoftBankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBaoBlooms(on: root)
        addBaoStems(on: root)
        addBaoLeaves(on: root)
        addBaoBees(on: root)
        addBaoDew(on: root)
        addBaoGrass(on: root)
        addBaoButterfly(on: root)
        addBaoStone(on: root)
        addBaoSoil(on: root)
        addBaoCloth(on: root)
        addBaoBase(on: root)
        addBaoShadow(on: root)
        polishSoftBankMossCrestMaterials(on: root)
    }

    private static func addBaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaoStems(on root: SCNNode) {
        if root.childNode(withName: "htBaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBaoBees(on root: SCNNode) {
        if root.childNode(withName: "htBaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaoDew(on root: SCNNode) {
        if root.childNode(withName: "htBaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htBaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaoStone(on root: SCNNode) {
        if root.childNode(withName: "htBaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htBaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htBaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaoBase(on root: SCNNode) {
        if root.childNode(withName: "htBaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htBaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
