import SceneKit
import UIKit

/// Soft HT SoftLabGlovesBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabGlovesBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFMBlooms(on: root)
        addGFMStems(on: root)
        addGFMLeaves(on: root)
        addGFMBees(on: root)
        addGFMDew(on: root)
        addGFMGrass(on: root)
        addGFMButterfly(on: root)
        addGFMStone(on: root)
        addGFMSoil(on: root)
        addGFMCloth(on: root)
        addGFMBase(on: root)
        addGFMShadow(on: root)
        polishSoftLabGlovesBarnMossCrestMaterials(on: root)
    }

    private static func addGFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabGlovesBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFMStems(on root: SCNNode) {
        if root.childNode(withName: "htGFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabGlovesBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabGlovesBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFMBees(on root: SCNNode) {
        if root.childNode(withName: "htGFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabGlovesBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFMDew(on root: SCNNode) {
        if root.childNode(withName: "htGFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabGlovesBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabGlovesBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabGlovesBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFMStone(on root: SCNNode) {
        if root.childNode(withName: "htGFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabGlovesBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabGlovesBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabGlovesBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFMBase(on root: SCNNode) {
        if root.childNode(withName: "htGFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabGlovesBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLabGlovesBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabGlovesBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
