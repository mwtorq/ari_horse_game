import SceneKit
import UIKit

/// Soft HT SoftFeedScoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedScoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSNBlooms(on: root)
        addBSNStems(on: root)
        addBSNLeaves(on: root)
        addBSNBees(on: root)
        addBSNDew(on: root)
        addBSNGrass(on: root)
        addBSNButterfly(on: root)
        addBSNStone(on: root)
        addBSNSoil(on: root)
        addBSNCloth(on: root)
        addBSNBase(on: root)
        addBSNShadow(on: root)
        polishSoftFeedScoopMossCrestMaterials(on: root)
    }

    private static func addBSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedScoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSNStems(on root: SCNNode) {
        if root.childNode(withName: "htBSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedScoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedScoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSNBees(on root: SCNNode) {
        if root.childNode(withName: "htBSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedScoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSNDew(on root: SCNNode) {
        if root.childNode(withName: "htBSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedScoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedScoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedScoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSNStone(on root: SCNNode) {
        if root.childNode(withName: "htBSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedScoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedScoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedScoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSNBase(on root: SCNNode) {
        if root.childNode(withName: "htBSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedScoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedScoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedScoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
