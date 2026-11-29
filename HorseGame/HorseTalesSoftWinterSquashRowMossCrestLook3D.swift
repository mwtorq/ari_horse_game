import SceneKit
import UIKit

/// Soft HT SoftWinterSquashRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterSquashRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJNBlooms(on: root)
        addAJNStems(on: root)
        addAJNLeaves(on: root)
        addAJNBees(on: root)
        addAJNDew(on: root)
        addAJNGrass(on: root)
        addAJNButterfly(on: root)
        addAJNStone(on: root)
        addAJNSoil(on: root)
        addAJNCloth(on: root)
        addAJNBase(on: root)
        addAJNShadow(on: root)
        polishSoftWinterSquashRowMossCrestMaterials(on: root)
    }

    private static func addAJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterSquashRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJNStems(on root: SCNNode) {
        if root.childNode(withName: "htAJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterSquashRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterSquashRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJNBees(on root: SCNNode) {
        if root.childNode(withName: "htAJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterSquashRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJNDew(on root: SCNNode) {
        if root.childNode(withName: "htAJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterSquashRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterSquashRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterSquashRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJNStone(on root: SCNNode) {
        if root.childNode(withName: "htAJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterSquashRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterSquashRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterSquashRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJNBase(on root: SCNNode) {
        if root.childNode(withName: "htAJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterSquashRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWinterSquashRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterSquashRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
