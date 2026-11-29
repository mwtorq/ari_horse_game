import SceneKit
import UIKit

/// Soft HT SoftCamelliaBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCamelliaBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOBBlooms(on: root)
        addAOBStems(on: root)
        addAOBLeaves(on: root)
        addAOBBees(on: root)
        addAOBDew(on: root)
        addAOBGrass(on: root)
        addAOBButterfly(on: root)
        addAOBStone(on: root)
        addAOBSoil(on: root)
        addAOBCloth(on: root)
        addAOBBase(on: root)
        addAOBShadow(on: root)
        polishSoftCamelliaBedMossCrestMaterials(on: root)
    }

    private static func addAOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCamelliaBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOBStems(on root: SCNNode) {
        if root.childNode(withName: "htAOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCamelliaBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCamelliaBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOBBees(on root: SCNNode) {
        if root.childNode(withName: "htAOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCamelliaBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOBDew(on root: SCNNode) {
        if root.childNode(withName: "htAOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCamelliaBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCamelliaBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCamelliaBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOBStone(on root: SCNNode) {
        if root.childNode(withName: "htAOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCamelliaBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCamelliaBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCamelliaBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOBBase(on root: SCNNode) {
        if root.childNode(withName: "htAOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCamelliaBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCamelliaBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCamelliaBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
