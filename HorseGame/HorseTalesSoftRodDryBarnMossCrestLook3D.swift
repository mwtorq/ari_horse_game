import SceneKit
import UIKit

/// Soft HT SoftRodDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJDBlooms(on: root)
        addKJDStems(on: root)
        addKJDLeaves(on: root)
        addKJDBees(on: root)
        addKJDDew(on: root)
        addKJDGrass(on: root)
        addKJDButterfly(on: root)
        addKJDStone(on: root)
        addKJDSoil(on: root)
        addKJDCloth(on: root)
        addKJDBase(on: root)
        addKJDShadow(on: root)
        polishSoftRodDryBarnMossCrestMaterials(on: root)
    }

    private static func addKJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJDStems(on root: SCNNode) {
        if root.childNode(withName: "htKJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJDBees(on root: SCNNode) {
        if root.childNode(withName: "htKJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJDDew(on root: SCNNode) {
        if root.childNode(withName: "htKJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJDStone(on root: SCNNode) {
        if root.childNode(withName: "htKJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJDBase(on root: SCNNode) {
        if root.childNode(withName: "htKJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
