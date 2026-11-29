import SceneKit
import UIKit

/// Soft HT SoftPitayaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPitayaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANNBlooms(on: root)
        addANNStems(on: root)
        addANNLeaves(on: root)
        addANNBees(on: root)
        addANNDew(on: root)
        addANNGrass(on: root)
        addANNButterfly(on: root)
        addANNStone(on: root)
        addANNSoil(on: root)
        addANNCloth(on: root)
        addANNBase(on: root)
        addANNShadow(on: root)
        polishSoftPitayaRowMossCrestMaterials(on: root)
    }

    private static func addANNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPitayaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANNStems(on root: SCNNode) {
        if root.childNode(withName: "htANNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPitayaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPitayaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANNBees(on root: SCNNode) {
        if root.childNode(withName: "htANNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPitayaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANNDew(on root: SCNNode) {
        if root.childNode(withName: "htANNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPitayaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANNGrass(on root: SCNNode) {
        if root.childNode(withName: "htANNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPitayaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPitayaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANNStone(on root: SCNNode) {
        if root.childNode(withName: "htANNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPitayaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANNSoil(on root: SCNNode) {
        if root.childNode(withName: "htANNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPitayaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANNCloth(on root: SCNNode) {
        if root.childNode(withName: "htANNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPitayaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANNBase(on root: SCNNode) {
        if root.childNode(withName: "htANNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPitayaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANNShadow(on root: SCNNode) {
        if root.childNode(withName: "htANNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPitayaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPitayaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
