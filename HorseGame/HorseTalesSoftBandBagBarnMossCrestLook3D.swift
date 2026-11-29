import SceneKit
import UIKit

/// Soft HT SoftBandBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMHBlooms(on: root)
        addKMHStems(on: root)
        addKMHLeaves(on: root)
        addKMHBees(on: root)
        addKMHDew(on: root)
        addKMHGrass(on: root)
        addKMHButterfly(on: root)
        addKMHStone(on: root)
        addKMHSoil(on: root)
        addKMHCloth(on: root)
        addKMHBase(on: root)
        addKMHShadow(on: root)
        polishSoftBandBagBarnMossCrestMaterials(on: root)
    }

    private static func addKMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMHStems(on root: SCNNode) {
        if root.childNode(withName: "htKMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMHBees(on root: SCNNode) {
        if root.childNode(withName: "htKMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMHDew(on root: SCNNode) {
        if root.childNode(withName: "htKMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMHStone(on root: SCNNode) {
        if root.childNode(withName: "htKMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMHBase(on root: SCNNode) {
        if root.childNode(withName: "htKMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBandBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
