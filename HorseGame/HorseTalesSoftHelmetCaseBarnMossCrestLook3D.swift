import SceneKit
import UIKit

/// Soft HT SoftHelmetCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDHBlooms(on: root)
        addIDHStems(on: root)
        addIDHLeaves(on: root)
        addIDHBees(on: root)
        addIDHDew(on: root)
        addIDHGrass(on: root)
        addIDHButterfly(on: root)
        addIDHStone(on: root)
        addIDHSoil(on: root)
        addIDHCloth(on: root)
        addIDHBase(on: root)
        addIDHShadow(on: root)
        polishSoftHelmetCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDHStems(on root: SCNNode) {
        if root.childNode(withName: "htIDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDHBees(on root: SCNNode) {
        if root.childNode(withName: "htIDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDHDew(on root: SCNNode) {
        if root.childNode(withName: "htIDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDHStone(on root: SCNNode) {
        if root.childNode(withName: "htIDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDHBase(on root: SCNNode) {
        if root.childNode(withName: "htIDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
