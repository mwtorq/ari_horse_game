import SceneKit
import UIKit

/// Soft HT SoftFootShearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFootShearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVXBlooms(on: root)
        addEVXStems(on: root)
        addEVXLeaves(on: root)
        addEVXBees(on: root)
        addEVXDew(on: root)
        addEVXGrass(on: root)
        addEVXButterfly(on: root)
        addEVXStone(on: root)
        addEVXSoil(on: root)
        addEVXCloth(on: root)
        addEVXBase(on: root)
        addEVXShadow(on: root)
        polishSoftFootShearMossCrestMaterials(on: root)
    }

    private static func addEVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFootShearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVXStems(on root: SCNNode) {
        if root.childNode(withName: "htEVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFootShearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFootShearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVXBees(on root: SCNNode) {
        if root.childNode(withName: "htEVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFootShearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVXDew(on root: SCNNode) {
        if root.childNode(withName: "htEVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFootShearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFootShearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFootShearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVXStone(on root: SCNNode) {
        if root.childNode(withName: "htEVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFootShearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFootShearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFootShearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVXBase(on root: SCNNode) {
        if root.childNode(withName: "htEVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFootShearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFootShearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFootShearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
