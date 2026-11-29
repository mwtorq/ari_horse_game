import SceneKit
import UIKit

/// Soft HT SoftCoreFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYHBlooms(on: root)
        addJYHStems(on: root)
        addJYHLeaves(on: root)
        addJYHBees(on: root)
        addJYHDew(on: root)
        addJYHGrass(on: root)
        addJYHButterfly(on: root)
        addJYHStone(on: root)
        addJYHSoil(on: root)
        addJYHCloth(on: root)
        addJYHBase(on: root)
        addJYHShadow(on: root)
        polishSoftCoreFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYHStems(on root: SCNNode) {
        if root.childNode(withName: "htJYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYHBees(on root: SCNNode) {
        if root.childNode(withName: "htJYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYHDew(on root: SCNNode) {
        if root.childNode(withName: "htJYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYHStone(on root: SCNNode) {
        if root.childNode(withName: "htJYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYHBase(on root: SCNNode) {
        if root.childNode(withName: "htJYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoreFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
