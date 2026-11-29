import SceneKit
import UIKit

/// Soft HT SoftRimBandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimBandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIBBlooms(on: root)
        addKIBStems(on: root)
        addKIBLeaves(on: root)
        addKIBBees(on: root)
        addKIBDew(on: root)
        addKIBGrass(on: root)
        addKIBButterfly(on: root)
        addKIBStone(on: root)
        addKIBSoil(on: root)
        addKIBCloth(on: root)
        addKIBBase(on: root)
        addKIBShadow(on: root)
        polishSoftRimBandBarnMossCrestMaterials(on: root)
    }

    private static func addKIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimBandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIBStems(on root: SCNNode) {
        if root.childNode(withName: "htKIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimBandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimBandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIBBees(on root: SCNNode) {
        if root.childNode(withName: "htKIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimBandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIBDew(on root: SCNNode) {
        if root.childNode(withName: "htKIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimBandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimBandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimBandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIBStone(on root: SCNNode) {
        if root.childNode(withName: "htKIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimBandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimBandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimBandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIBBase(on root: SCNNode) {
        if root.childNode(withName: "htKIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimBandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimBandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimBandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
