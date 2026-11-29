import SceneKit
import UIKit

/// Soft HT SoftGuavaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuavaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMNBlooms(on: root)
        addAMNStems(on: root)
        addAMNLeaves(on: root)
        addAMNBees(on: root)
        addAMNDew(on: root)
        addAMNGrass(on: root)
        addAMNButterfly(on: root)
        addAMNStone(on: root)
        addAMNSoil(on: root)
        addAMNCloth(on: root)
        addAMNBase(on: root)
        addAMNShadow(on: root)
        polishSoftGuavaRowMossCrestMaterials(on: root)
    }

    private static func addAMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuavaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMNStems(on root: SCNNode) {
        if root.childNode(withName: "htAMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuavaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuavaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMNBees(on root: SCNNode) {
        if root.childNode(withName: "htAMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuavaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMNDew(on root: SCNNode) {
        if root.childNode(withName: "htAMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuavaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuavaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuavaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMNStone(on root: SCNNode) {
        if root.childNode(withName: "htAMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuavaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGuavaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGuavaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMNBase(on root: SCNNode) {
        if root.childNode(withName: "htAMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGuavaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGuavaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuavaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
