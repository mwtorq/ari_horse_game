import SceneKit
import UIKit

/// Soft HT SoftAbscessPoulticeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbscessPoulticeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTHBlooms(on: root)
        addBTHStems(on: root)
        addBTHLeaves(on: root)
        addBTHBees(on: root)
        addBTHDew(on: root)
        addBTHGrass(on: root)
        addBTHButterfly(on: root)
        addBTHStone(on: root)
        addBTHSoil(on: root)
        addBTHCloth(on: root)
        addBTHBase(on: root)
        addBTHShadow(on: root)
        polishSoftAbscessPoulticeMossCrestMaterials(on: root)
    }

    private static func addBTHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbscessPoulticeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTHStems(on root: SCNNode) {
        if root.childNode(withName: "htBTHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbscessPoulticeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbscessPoulticeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTHBees(on root: SCNNode) {
        if root.childNode(withName: "htBTHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbscessPoulticeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTHDew(on root: SCNNode) {
        if root.childNode(withName: "htBTHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbscessPoulticeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbscessPoulticeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbscessPoulticeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTHStone(on root: SCNNode) {
        if root.childNode(withName: "htBTHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbscessPoulticeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAbscessPoulticeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAbscessPoulticeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTHBase(on root: SCNNode) {
        if root.childNode(withName: "htBTHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAbscessPoulticeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAbscessPoulticeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbscessPoulticeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
