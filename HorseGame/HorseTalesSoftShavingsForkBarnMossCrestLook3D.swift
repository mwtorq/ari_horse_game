import SceneKit
import UIKit

/// Soft HT SoftShavingsForkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShavingsForkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQHBlooms(on: root)
        addFQHStems(on: root)
        addFQHLeaves(on: root)
        addFQHBees(on: root)
        addFQHDew(on: root)
        addFQHGrass(on: root)
        addFQHButterfly(on: root)
        addFQHStone(on: root)
        addFQHSoil(on: root)
        addFQHCloth(on: root)
        addFQHBase(on: root)
        addFQHShadow(on: root)
        polishSoftShavingsForkBarnMossCrestMaterials(on: root)
    }

    private static func addFQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShavingsForkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQHStems(on root: SCNNode) {
        if root.childNode(withName: "htFQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShavingsForkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShavingsForkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQHBees(on root: SCNNode) {
        if root.childNode(withName: "htFQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShavingsForkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQHDew(on root: SCNNode) {
        if root.childNode(withName: "htFQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShavingsForkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShavingsForkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShavingsForkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQHStone(on root: SCNNode) {
        if root.childNode(withName: "htFQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShavingsForkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShavingsForkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShavingsForkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQHBase(on root: SCNNode) {
        if root.childNode(withName: "htFQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShavingsForkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShavingsForkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShavingsForkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
