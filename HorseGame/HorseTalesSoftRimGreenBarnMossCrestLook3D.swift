import SceneKit
import UIKit

/// Soft HT SoftRimGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHHBlooms(on: root)
        addKHHStems(on: root)
        addKHHLeaves(on: root)
        addKHHBees(on: root)
        addKHHDew(on: root)
        addKHHGrass(on: root)
        addKHHButterfly(on: root)
        addKHHStone(on: root)
        addKHHSoil(on: root)
        addKHHCloth(on: root)
        addKHHBase(on: root)
        addKHHShadow(on: root)
        polishSoftRimGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHHStems(on root: SCNNode) {
        if root.childNode(withName: "htKHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHHBees(on root: SCNNode) {
        if root.childNode(withName: "htKHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHHDew(on root: SCNNode) {
        if root.childNode(withName: "htKHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHHStone(on root: SCNNode) {
        if root.childNode(withName: "htKHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHHBase(on root: SCNNode) {
        if root.childNode(withName: "htKHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRimGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
