import SceneKit
import UIKit

/// Soft HT SoftCreamSeparatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreamSeparatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARXBlooms(on: root)
        addARXStems(on: root)
        addARXLeaves(on: root)
        addARXBees(on: root)
        addARXDew(on: root)
        addARXGrass(on: root)
        addARXButterfly(on: root)
        addARXStone(on: root)
        addARXSoil(on: root)
        addARXCloth(on: root)
        addARXBase(on: root)
        addARXShadow(on: root)
        polishSoftCreamSeparatorMossCrestMaterials(on: root)
    }

    private static func addARXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreamSeparatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARXStems(on root: SCNNode) {
        if root.childNode(withName: "htARXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreamSeparatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreamSeparatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARXBees(on root: SCNNode) {
        if root.childNode(withName: "htARXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreamSeparatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARXDew(on root: SCNNode) {
        if root.childNode(withName: "htARXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreamSeparatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARXGrass(on root: SCNNode) {
        if root.childNode(withName: "htARXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreamSeparatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreamSeparatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARXStone(on root: SCNNode) {
        if root.childNode(withName: "htARXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreamSeparatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARXSoil(on root: SCNNode) {
        if root.childNode(withName: "htARXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCreamSeparatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARXCloth(on root: SCNNode) {
        if root.childNode(withName: "htARXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCreamSeparatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARXBase(on root: SCNNode) {
        if root.childNode(withName: "htARXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCreamSeparatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARXShadow(on root: SCNNode) {
        if root.childNode(withName: "htARXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCreamSeparatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreamSeparatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
