import SceneKit
import UIKit

/// Soft HT SoftBreastplateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreastplateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJHBlooms(on: root)
        addFJHStems(on: root)
        addFJHLeaves(on: root)
        addFJHBees(on: root)
        addFJHDew(on: root)
        addFJHGrass(on: root)
        addFJHButterfly(on: root)
        addFJHStone(on: root)
        addFJHSoil(on: root)
        addFJHCloth(on: root)
        addFJHBase(on: root)
        addFJHShadow(on: root)
        polishSoftBreastplateBarnMossCrestMaterials(on: root)
    }

    private static func addFJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreastplateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJHStems(on root: SCNNode) {
        if root.childNode(withName: "htFJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreastplateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreastplateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJHBees(on root: SCNNode) {
        if root.childNode(withName: "htFJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreastplateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJHDew(on root: SCNNode) {
        if root.childNode(withName: "htFJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreastplateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreastplateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreastplateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJHStone(on root: SCNNode) {
        if root.childNode(withName: "htFJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreastplateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreastplateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreastplateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJHBase(on root: SCNNode) {
        if root.childNode(withName: "htFJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreastplateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreastplateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreastplateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
