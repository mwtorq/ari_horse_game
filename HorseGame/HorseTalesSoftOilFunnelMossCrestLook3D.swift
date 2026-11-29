import SceneKit
import UIKit

/// Soft HT SoftOilFunnelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilFunnelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECBBlooms(on: root)
        addECBStems(on: root)
        addECBLeaves(on: root)
        addECBBees(on: root)
        addECBDew(on: root)
        addECBGrass(on: root)
        addECBButterfly(on: root)
        addECBStone(on: root)
        addECBSoil(on: root)
        addECBCloth(on: root)
        addECBBase(on: root)
        addECBShadow(on: root)
        polishSoftOilFunnelMossCrestMaterials(on: root)
    }

    private static func addECBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilFunnelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECBStems(on root: SCNNode) {
        if root.childNode(withName: "htECBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilFunnelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilFunnelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECBBees(on root: SCNNode) {
        if root.childNode(withName: "htECBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilFunnelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECBDew(on root: SCNNode) {
        if root.childNode(withName: "htECBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilFunnelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECBGrass(on root: SCNNode) {
        if root.childNode(withName: "htECBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilFunnelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilFunnelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECBStone(on root: SCNNode) {
        if root.childNode(withName: "htECBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilFunnelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECBSoil(on root: SCNNode) {
        if root.childNode(withName: "htECBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilFunnelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECBCloth(on root: SCNNode) {
        if root.childNode(withName: "htECBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilFunnelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECBBase(on root: SCNNode) {
        if root.childNode(withName: "htECBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilFunnelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECBShadow(on root: SCNNode) {
        if root.childNode(withName: "htECBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOilFunnelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilFunnelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
