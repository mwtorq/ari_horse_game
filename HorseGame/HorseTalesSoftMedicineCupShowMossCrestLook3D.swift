import SceneKit
import UIKit

/// Soft HT SoftMedicineCupShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedicineCupShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBHBlooms(on: root)
        addGBHStems(on: root)
        addGBHLeaves(on: root)
        addGBHBees(on: root)
        addGBHDew(on: root)
        addGBHGrass(on: root)
        addGBHButterfly(on: root)
        addGBHStone(on: root)
        addGBHSoil(on: root)
        addGBHCloth(on: root)
        addGBHBase(on: root)
        addGBHShadow(on: root)
        polishSoftMedicineCupShowMossCrestMaterials(on: root)
    }

    private static func addGBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedicineCupShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBHStems(on root: SCNNode) {
        if root.childNode(withName: "htGBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedicineCupShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedicineCupShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBHBees(on root: SCNNode) {
        if root.childNode(withName: "htGBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedicineCupShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBHDew(on root: SCNNode) {
        if root.childNode(withName: "htGBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedicineCupShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedicineCupShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedicineCupShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBHStone(on root: SCNNode) {
        if root.childNode(withName: "htGBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedicineCupShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedicineCupShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedicineCupShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBHBase(on root: SCNNode) {
        if root.childNode(withName: "htGBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedicineCupShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedicineCupShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedicineCupShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
