import SceneKit
import UIKit

/// Soft HT SoftTruFlatePlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTruFlatePlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENNBlooms(on: root)
        addENNStems(on: root)
        addENNLeaves(on: root)
        addENNBees(on: root)
        addENNDew(on: root)
        addENNGrass(on: root)
        addENNButterfly(on: root)
        addENNStone(on: root)
        addENNSoil(on: root)
        addENNCloth(on: root)
        addENNBase(on: root)
        addENNShadow(on: root)
        polishSoftTruFlatePlugMossCrestMaterials(on: root)
    }

    private static func addENNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTruFlatePlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENNStems(on root: SCNNode) {
        if root.childNode(withName: "htENNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTruFlatePlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTruFlatePlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENNBees(on root: SCNNode) {
        if root.childNode(withName: "htENNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTruFlatePlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENNDew(on root: SCNNode) {
        if root.childNode(withName: "htENNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTruFlatePlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENNGrass(on root: SCNNode) {
        if root.childNode(withName: "htENNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTruFlatePlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTruFlatePlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENNStone(on root: SCNNode) {
        if root.childNode(withName: "htENNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTruFlatePlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENNSoil(on root: SCNNode) {
        if root.childNode(withName: "htENNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTruFlatePlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENNCloth(on root: SCNNode) {
        if root.childNode(withName: "htENNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTruFlatePlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENNBase(on root: SCNNode) {
        if root.childNode(withName: "htENNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTruFlatePlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENNShadow(on root: SCNNode) {
        if root.childNode(withName: "htENNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTruFlatePlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTruFlatePlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
