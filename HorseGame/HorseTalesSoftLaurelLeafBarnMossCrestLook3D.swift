import SceneKit
import UIKit

/// Soft HT SoftLaurelLeafBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelLeafBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEMBlooms(on: root)
        addJEMStems(on: root)
        addJEMLeaves(on: root)
        addJEMBees(on: root)
        addJEMDew(on: root)
        addJEMGrass(on: root)
        addJEMButterfly(on: root)
        addJEMStone(on: root)
        addJEMSoil(on: root)
        addJEMCloth(on: root)
        addJEMBase(on: root)
        addJEMShadow(on: root)
        polishSoftLaurelLeafBarnMossCrestMaterials(on: root)
    }

    private static func addJEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelLeafBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEMStems(on root: SCNNode) {
        if root.childNode(withName: "htJEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelLeafBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelLeafBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEMBees(on root: SCNNode) {
        if root.childNode(withName: "htJEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelLeafBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEMDew(on root: SCNNode) {
        if root.childNode(withName: "htJEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelLeafBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelLeafBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelLeafBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEMStone(on root: SCNNode) {
        if root.childNode(withName: "htJEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelLeafBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelLeafBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelLeafBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEMBase(on root: SCNNode) {
        if root.childNode(withName: "htJEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelLeafBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelLeafBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelLeafBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
