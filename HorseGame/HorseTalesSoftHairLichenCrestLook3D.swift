import SceneKit
import UIKit

/// Soft HT SoftHairLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHaoBlooms(on: root)
        addHaoStems(on: root)
        addHaoLeaves(on: root)
        addHaoBees(on: root)
        addHaoDew(on: root)
        addHaoGrass(on: root)
        addHaoButterfly(on: root)
        addHaoStone(on: root)
        addHaoSoil(on: root)
        addHaoCloth(on: root)
        addHaoBase(on: root)
        addHaoShadow(on: root)
        polishSoftHairLichenCrestMaterials(on: root)
    }

    private static func addHaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaoStems(on root: SCNNode) {
        if root.childNode(withName: "htHaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHaoBees(on root: SCNNode) {
        if root.childNode(withName: "htHaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaoDew(on root: SCNNode) {
        if root.childNode(withName: "htHaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htHaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaoStone(on root: SCNNode) {
        if root.childNode(withName: "htHaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htHaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHairLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htHaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHairLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaoBase(on root: SCNNode) {
        if root.childNode(withName: "htHaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHairLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htHaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaoShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHairLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
