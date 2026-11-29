import SceneKit
import UIKit

/// Soft HT SoftPlaquePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaquePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYNBlooms(on: root)
        addIYNStems(on: root)
        addIYNLeaves(on: root)
        addIYNBees(on: root)
        addIYNDew(on: root)
        addIYNGrass(on: root)
        addIYNButterfly(on: root)
        addIYNStone(on: root)
        addIYNSoil(on: root)
        addIYNCloth(on: root)
        addIYNBase(on: root)
        addIYNShadow(on: root)
        polishSoftPlaquePinBarnMossCrestMaterials(on: root)
    }

    private static func addIYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaquePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYNStems(on root: SCNNode) {
        if root.childNode(withName: "htIYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaquePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaquePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYNBees(on root: SCNNode) {
        if root.childNode(withName: "htIYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaquePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYNDew(on root: SCNNode) {
        if root.childNode(withName: "htIYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaquePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaquePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaquePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYNStone(on root: SCNNode) {
        if root.childNode(withName: "htIYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaquePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaquePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaquePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYNBase(on root: SCNNode) {
        if root.childNode(withName: "htIYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaquePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaquePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaquePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
