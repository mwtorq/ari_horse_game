import SceneKit
import UIKit

/// Soft HT SoftCombinationBCMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCombinationBCMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOHBlooms(on: root)
        addFOHStems(on: root)
        addFOHLeaves(on: root)
        addFOHBees(on: root)
        addFOHDew(on: root)
        addFOHGrass(on: root)
        addFOHButterfly(on: root)
        addFOHStone(on: root)
        addFOHSoil(on: root)
        addFOHCloth(on: root)
        addFOHBase(on: root)
        addFOHShadow(on: root)
        polishSoftCombinationBCMossCrestMaterials(on: root)
    }

    private static func addFOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCombinationBCMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOHStems(on root: SCNNode) {
        if root.childNode(withName: "htFOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCombinationBCMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCombinationBCMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOHBees(on root: SCNNode) {
        if root.childNode(withName: "htFOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCombinationBCMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOHDew(on root: SCNNode) {
        if root.childNode(withName: "htFOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCombinationBCMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCombinationBCMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCombinationBCMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOHStone(on root: SCNNode) {
        if root.childNode(withName: "htFOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCombinationBCMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCombinationBCMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCombinationBCMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOHBase(on root: SCNNode) {
        if root.childNode(withName: "htFOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCombinationBCMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCombinationBCMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCombinationBCMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
