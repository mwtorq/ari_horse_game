import SceneKit
import UIKit

/// Soft HT SoftRimSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHDBlooms(on: root)
        addKHDStems(on: root)
        addKHDLeaves(on: root)
        addKHDBees(on: root)
        addKHDDew(on: root)
        addKHDGrass(on: root)
        addKHDButterfly(on: root)
        addKHDStone(on: root)
        addKHDSoil(on: root)
        addKHDCloth(on: root)
        addKHDBase(on: root)
        addKHDShadow(on: root)
        polishSoftRimSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHDStems(on root: SCNNode) {
        if root.childNode(withName: "htKHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHDBees(on root: SCNNode) {
        if root.childNode(withName: "htKHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHDDew(on root: SCNNode) {
        if root.childNode(withName: "htKHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHDStone(on root: SCNNode) {
        if root.childNode(withName: "htKHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHDBase(on root: SCNNode) {
        if root.childNode(withName: "htKHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
