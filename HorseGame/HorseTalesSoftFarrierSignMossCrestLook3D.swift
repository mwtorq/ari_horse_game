import SceneKit
import UIKit

/// Soft HT SoftFarrierSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNNBlooms(on: root)
        addHNNStems(on: root)
        addHNNLeaves(on: root)
        addHNNBees(on: root)
        addHNNDew(on: root)
        addHNNGrass(on: root)
        addHNNButterfly(on: root)
        addHNNStone(on: root)
        addHNNSoil(on: root)
        addHNNCloth(on: root)
        addHNNBase(on: root)
        addHNNShadow(on: root)
        polishSoftFarrierSignMossCrestMaterials(on: root)
    }

    private static func addHNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNNStems(on root: SCNNode) {
        if root.childNode(withName: "htHNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNNBees(on root: SCNNode) {
        if root.childNode(withName: "htHNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNNDew(on root: SCNNode) {
        if root.childNode(withName: "htHNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNNStone(on root: SCNNode) {
        if root.childNode(withName: "htHNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNNBase(on root: SCNNode) {
        if root.childNode(withName: "htHNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
