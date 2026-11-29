import SceneKit
import UIKit

/// Soft HT SoftKnockoutPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnockoutPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEMBlooms(on: root)
        addEEMStems(on: root)
        addEEMLeaves(on: root)
        addEEMBees(on: root)
        addEEMDew(on: root)
        addEEMGrass(on: root)
        addEEMButterfly(on: root)
        addEEMStone(on: root)
        addEEMSoil(on: root)
        addEEMCloth(on: root)
        addEEMBase(on: root)
        addEEMShadow(on: root)
        polishSoftKnockoutPunchMossCrestMaterials(on: root)
    }

    private static func addEEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnockoutPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEMStems(on root: SCNNode) {
        if root.childNode(withName: "htEEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnockoutPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnockoutPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEMBees(on root: SCNNode) {
        if root.childNode(withName: "htEEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnockoutPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEMDew(on root: SCNNode) {
        if root.childNode(withName: "htEEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnockoutPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnockoutPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnockoutPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEMStone(on root: SCNNode) {
        if root.childNode(withName: "htEEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnockoutPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnockoutPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnockoutPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEMBase(on root: SCNNode) {
        if root.childNode(withName: "htEEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnockoutPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnockoutPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnockoutPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
