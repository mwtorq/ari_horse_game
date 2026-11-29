import SceneKit
import UIKit

/// Soft HT SoftLightBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLightBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMHBlooms(on: root)
        addCMHStems(on: root)
        addCMHLeaves(on: root)
        addCMHBees(on: root)
        addCMHDew(on: root)
        addCMHGrass(on: root)
        addCMHButterfly(on: root)
        addCMHStone(on: root)
        addCMHSoil(on: root)
        addCMHCloth(on: root)
        addCMHBase(on: root)
        addCMHShadow(on: root)
        polishSoftLightBoxMossCrestMaterials(on: root)
    }

    private static func addCMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLightBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMHStems(on root: SCNNode) {
        if root.childNode(withName: "htCMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLightBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLightBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMHBees(on root: SCNNode) {
        if root.childNode(withName: "htCMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLightBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMHDew(on root: SCNNode) {
        if root.childNode(withName: "htCMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLightBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLightBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLightBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMHStone(on root: SCNNode) {
        if root.childNode(withName: "htCMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLightBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLightBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLightBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMHBase(on root: SCNNode) {
        if root.childNode(withName: "htCMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLightBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLightBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLightBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
