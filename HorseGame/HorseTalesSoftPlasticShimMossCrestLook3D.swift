import SceneKit
import UIKit

/// Soft HT SoftPlasticShimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasticShimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGNBlooms(on: root)
        addEGNStems(on: root)
        addEGNLeaves(on: root)
        addEGNBees(on: root)
        addEGNDew(on: root)
        addEGNGrass(on: root)
        addEGNButterfly(on: root)
        addEGNStone(on: root)
        addEGNSoil(on: root)
        addEGNCloth(on: root)
        addEGNBase(on: root)
        addEGNShadow(on: root)
        polishSoftPlasticShimMossCrestMaterials(on: root)
    }

    private static func addEGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasticShimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGNStems(on root: SCNNode) {
        if root.childNode(withName: "htEGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasticShimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasticShimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGNBees(on root: SCNNode) {
        if root.childNode(withName: "htEGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasticShimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGNDew(on root: SCNNode) {
        if root.childNode(withName: "htEGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasticShimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasticShimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasticShimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGNStone(on root: SCNNode) {
        if root.childNode(withName: "htEGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasticShimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticShimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticShimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGNBase(on root: SCNNode) {
        if root.childNode(withName: "htEGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticShimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticShimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasticShimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
