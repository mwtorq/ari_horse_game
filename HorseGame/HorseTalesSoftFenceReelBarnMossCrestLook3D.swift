import SceneKit
import UIKit

/// Soft HT SoftFenceReelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceReelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWHBlooms(on: root)
        addGWHStems(on: root)
        addGWHLeaves(on: root)
        addGWHBees(on: root)
        addGWHDew(on: root)
        addGWHGrass(on: root)
        addGWHButterfly(on: root)
        addGWHStone(on: root)
        addGWHSoil(on: root)
        addGWHCloth(on: root)
        addGWHBase(on: root)
        addGWHShadow(on: root)
        polishSoftFenceReelBarnMossCrestMaterials(on: root)
    }

    private static func addGWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceReelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWHStems(on root: SCNNode) {
        if root.childNode(withName: "htGWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceReelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceReelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWHBees(on root: SCNNode) {
        if root.childNode(withName: "htGWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceReelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWHDew(on root: SCNNode) {
        if root.childNode(withName: "htGWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceReelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceReelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceReelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWHStone(on root: SCNNode) {
        if root.childNode(withName: "htGWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceReelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceReelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceReelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWHBase(on root: SCNNode) {
        if root.childNode(withName: "htGWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceReelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceReelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceReelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
