import SceneKit
import UIKit

/// Soft HT SoftJointSuppMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJointSuppMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSZBlooms(on: root)
        addBSZStems(on: root)
        addBSZLeaves(on: root)
        addBSZBees(on: root)
        addBSZDew(on: root)
        addBSZGrass(on: root)
        addBSZButterfly(on: root)
        addBSZStone(on: root)
        addBSZSoil(on: root)
        addBSZCloth(on: root)
        addBSZBase(on: root)
        addBSZShadow(on: root)
        polishSoftJointSuppMossCrestMaterials(on: root)
    }

    private static func addBSZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJointSuppMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSZStems(on root: SCNNode) {
        if root.childNode(withName: "htBSZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJointSuppMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJointSuppMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSZBees(on root: SCNNode) {
        if root.childNode(withName: "htBSZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJointSuppMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSZDew(on root: SCNNode) {
        if root.childNode(withName: "htBSZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJointSuppMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJointSuppMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJointSuppMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSZStone(on root: SCNNode) {
        if root.childNode(withName: "htBSZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJointSuppMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJointSuppMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJointSuppMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSZBase(on root: SCNNode) {
        if root.childNode(withName: "htBSZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJointSuppMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJointSuppMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJointSuppMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
