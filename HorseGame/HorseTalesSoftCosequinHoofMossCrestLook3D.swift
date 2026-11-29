import SceneKit
import UIKit

/// Soft HT SoftCosequinHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCosequinHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEMBlooms(on: root)
        addFEMStems(on: root)
        addFEMLeaves(on: root)
        addFEMBees(on: root)
        addFEMDew(on: root)
        addFEMGrass(on: root)
        addFEMButterfly(on: root)
        addFEMStone(on: root)
        addFEMSoil(on: root)
        addFEMCloth(on: root)
        addFEMBase(on: root)
        addFEMShadow(on: root)
        polishSoftCosequinHoofMossCrestMaterials(on: root)
    }

    private static func addFEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCosequinHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEMStems(on root: SCNNode) {
        if root.childNode(withName: "htFEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCosequinHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCosequinHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEMBees(on root: SCNNode) {
        if root.childNode(withName: "htFEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCosequinHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEMDew(on root: SCNNode) {
        if root.childNode(withName: "htFEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCosequinHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCosequinHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCosequinHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEMStone(on root: SCNNode) {
        if root.childNode(withName: "htFEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCosequinHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosequinHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosequinHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEMBase(on root: SCNNode) {
        if root.childNode(withName: "htFEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosequinHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCosequinHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCosequinHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
