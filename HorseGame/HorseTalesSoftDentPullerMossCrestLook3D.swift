import SceneKit
import UIKit

/// Soft HT SoftDentPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETHBlooms(on: root)
        addETHStems(on: root)
        addETHLeaves(on: root)
        addETHBees(on: root)
        addETHDew(on: root)
        addETHGrass(on: root)
        addETHButterfly(on: root)
        addETHStone(on: root)
        addETHSoil(on: root)
        addETHCloth(on: root)
        addETHBase(on: root)
        addETHShadow(on: root)
        polishSoftDentPullerMossCrestMaterials(on: root)
    }

    private static func addETHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETHStems(on root: SCNNode) {
        if root.childNode(withName: "htETHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETHBees(on root: SCNNode) {
        if root.childNode(withName: "htETHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETHDew(on root: SCNNode) {
        if root.childNode(withName: "htETHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETHGrass(on root: SCNNode) {
        if root.childNode(withName: "htETHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETHStone(on root: SCNNode) {
        if root.childNode(withName: "htETHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETHSoil(on root: SCNNode) {
        if root.childNode(withName: "htETHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETHCloth(on root: SCNNode) {
        if root.childNode(withName: "htETHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETHBase(on root: SCNNode) {
        if root.childNode(withName: "htETHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETHShadow(on root: SCNNode) {
        if root.childNode(withName: "htETHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDentPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
