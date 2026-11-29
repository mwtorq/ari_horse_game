import SceneKit
import UIKit

/// Soft HT SoftRimShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHRBlooms(on: root)
        addKHRStems(on: root)
        addKHRLeaves(on: root)
        addKHRBees(on: root)
        addKHRDew(on: root)
        addKHRGrass(on: root)
        addKHRButterfly(on: root)
        addKHRStone(on: root)
        addKHRSoil(on: root)
        addKHRCloth(on: root)
        addKHRBase(on: root)
        addKHRShadow(on: root)
        polishSoftRimShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHRStems(on root: SCNNode) {
        if root.childNode(withName: "htKHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHRBees(on root: SCNNode) {
        if root.childNode(withName: "htKHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHRDew(on root: SCNNode) {
        if root.childNode(withName: "htKHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHRStone(on root: SCNNode) {
        if root.childNode(withName: "htKHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHRBase(on root: SCNNode) {
        if root.childNode(withName: "htKHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
