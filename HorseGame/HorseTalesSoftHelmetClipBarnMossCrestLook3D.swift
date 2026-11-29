import SceneKit
import UIKit

/// Soft HT SoftHelmetClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDNBlooms(on: root)
        addIDNStems(on: root)
        addIDNLeaves(on: root)
        addIDNBees(on: root)
        addIDNDew(on: root)
        addIDNGrass(on: root)
        addIDNButterfly(on: root)
        addIDNStone(on: root)
        addIDNSoil(on: root)
        addIDNCloth(on: root)
        addIDNBase(on: root)
        addIDNShadow(on: root)
        polishSoftHelmetClipBarnMossCrestMaterials(on: root)
    }

    private static func addIDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDNStems(on root: SCNNode) {
        if root.childNode(withName: "htIDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDNBees(on root: SCNNode) {
        if root.childNode(withName: "htIDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDNDew(on root: SCNNode) {
        if root.childNode(withName: "htIDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDNStone(on root: SCNNode) {
        if root.childNode(withName: "htIDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDNBase(on root: SCNNode) {
        if root.childNode(withName: "htIDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
