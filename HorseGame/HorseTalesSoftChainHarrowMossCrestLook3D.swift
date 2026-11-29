import SceneKit
import UIKit

/// Soft HT SoftChainHarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainHarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCABBlooms(on: root)
        addCABStems(on: root)
        addCABLeaves(on: root)
        addCABBees(on: root)
        addCABDew(on: root)
        addCABGrass(on: root)
        addCABButterfly(on: root)
        addCABStone(on: root)
        addCABSoil(on: root)
        addCABCloth(on: root)
        addCABBase(on: root)
        addCABShadow(on: root)
        polishSoftChainHarrowMossCrestMaterials(on: root)
    }

    private static func addCABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainHarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCABStems(on root: SCNNode) {
        if root.childNode(withName: "htCABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainHarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainHarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCABBees(on root: SCNNode) {
        if root.childNode(withName: "htCABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainHarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCABDew(on root: SCNNode) {
        if root.childNode(withName: "htCABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainHarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCABGrass(on root: SCNNode) {
        if root.childNode(withName: "htCABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainHarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainHarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCABStone(on root: SCNNode) {
        if root.childNode(withName: "htCABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainHarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCABSoil(on root: SCNNode) {
        if root.childNode(withName: "htCABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChainHarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCABCloth(on root: SCNNode) {
        if root.childNode(withName: "htCABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChainHarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCABBase(on root: SCNNode) {
        if root.childNode(withName: "htCABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChainHarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCABShadow(on root: SCNNode) {
        if root.childNode(withName: "htCABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCABShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChainHarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainHarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
