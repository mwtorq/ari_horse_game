import SceneKit
import UIKit

/// Soft HT SoftFeedBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSMBlooms(on: root)
        addBSMStems(on: root)
        addBSMLeaves(on: root)
        addBSMBees(on: root)
        addBSMDew(on: root)
        addBSMGrass(on: root)
        addBSMButterfly(on: root)
        addBSMStone(on: root)
        addBSMSoil(on: root)
        addBSMCloth(on: root)
        addBSMBase(on: root)
        addBSMShadow(on: root)
        polishSoftFeedBagMossCrestMaterials(on: root)
    }

    private static func addBSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSMStems(on root: SCNNode) {
        if root.childNode(withName: "htBSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSMBees(on root: SCNNode) {
        if root.childNode(withName: "htBSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSMDew(on root: SCNNode) {
        if root.childNode(withName: "htBSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSMStone(on root: SCNNode) {
        if root.childNode(withName: "htBSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSMBase(on root: SCNNode) {
        if root.childNode(withName: "htBSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
