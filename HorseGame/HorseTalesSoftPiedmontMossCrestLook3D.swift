import SceneKit
import UIKit

/// Soft HT SoftPiedmontMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPiedmontMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPswBlooms(on: root)
        addPswStems(on: root)
        addPswLeaves(on: root)
        addPswBees(on: root)
        addPswDew(on: root)
        addPswGrass(on: root)
        addPswButterfly(on: root)
        addPswStone(on: root)
        addPswSoil(on: root)
        addPswCloth(on: root)
        addPswBase(on: root)
        addPswShadow(on: root)
        polishSoftPiedmontMossCrestMaterials(on: root)
    }

    private static func addPswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPiedmontMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPswStems(on root: SCNNode) {
        if root.childNode(withName: "htPswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPiedmontMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPiedmontMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPswBees(on root: SCNNode) {
        if root.childNode(withName: "htPswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPiedmontMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPswDew(on root: SCNNode) {
        if root.childNode(withName: "htPswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPiedmontMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPswGrass(on root: SCNNode) {
        if root.childNode(withName: "htPswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPiedmontMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPiedmontMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPswStone(on root: SCNNode) {
        if root.childNode(withName: "htPswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPiedmontMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPswSoil(on root: SCNNode) {
        if root.childNode(withName: "htPswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPiedmontMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPswCloth(on root: SCNNode) {
        if root.childNode(withName: "htPswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPiedmontMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPswBase(on root: SCNNode) {
        if root.childNode(withName: "htPswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPiedmontMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPswShadow(on root: SCNNode) {
        if root.childNode(withName: "htPswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPswShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPiedmontMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPiedmontMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
