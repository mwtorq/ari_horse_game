import SceneKit
import UIKit

/// Soft HT SoftCrowfootWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrowfootWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWHBlooms(on: root)
        addCWHStems(on: root)
        addCWHLeaves(on: root)
        addCWHBees(on: root)
        addCWHDew(on: root)
        addCWHGrass(on: root)
        addCWHButterfly(on: root)
        addCWHStone(on: root)
        addCWHSoil(on: root)
        addCWHCloth(on: root)
        addCWHBase(on: root)
        addCWHShadow(on: root)
        polishSoftCrowfootWrenchMossCrestMaterials(on: root)
    }

    private static func addCWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrowfootWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWHStems(on root: SCNNode) {
        if root.childNode(withName: "htCWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrowfootWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrowfootWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWHBees(on root: SCNNode) {
        if root.childNode(withName: "htCWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrowfootWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWHDew(on root: SCNNode) {
        if root.childNode(withName: "htCWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrowfootWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrowfootWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrowfootWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWHStone(on root: SCNNode) {
        if root.childNode(withName: "htCWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrowfootWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowfootWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowfootWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWHBase(on root: SCNNode) {
        if root.childNode(withName: "htCWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowfootWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowfootWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrowfootWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
