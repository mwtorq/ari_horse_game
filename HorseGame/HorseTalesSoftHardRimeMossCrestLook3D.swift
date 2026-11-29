import SceneKit
import UIKit

/// Soft HT SoftHardRimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardRimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJaoBlooms(on: root)
        addJaoStems(on: root)
        addJaoLeaves(on: root)
        addJaoBees(on: root)
        addJaoDew(on: root)
        addJaoGrass(on: root)
        addJaoButterfly(on: root)
        addJaoStone(on: root)
        addJaoSoil(on: root)
        addJaoCloth(on: root)
        addJaoBase(on: root)
        addJaoShadow(on: root)
        polishSoftHardRimeMossCrestMaterials(on: root)
    }

    private static func addJaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardRimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaoStems(on root: SCNNode) {
        if root.childNode(withName: "htJaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardRimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardRimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJaoBees(on root: SCNNode) {
        if root.childNode(withName: "htJaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardRimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaoDew(on root: SCNNode) {
        if root.childNode(withName: "htJaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardRimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htJaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardRimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardRimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaoStone(on root: SCNNode) {
        if root.childNode(withName: "htJaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardRimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htJaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardRimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htJaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardRimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaoBase(on root: SCNNode) {
        if root.childNode(withName: "htJaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardRimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htJaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHardRimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardRimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
