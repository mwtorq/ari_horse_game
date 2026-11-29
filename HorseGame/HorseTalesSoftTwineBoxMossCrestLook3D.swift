import SceneKit
import UIKit

/// Soft HT SoftTwineBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwineBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAXBlooms(on: root)
        addCAXStems(on: root)
        addCAXLeaves(on: root)
        addCAXBees(on: root)
        addCAXDew(on: root)
        addCAXGrass(on: root)
        addCAXButterfly(on: root)
        addCAXStone(on: root)
        addCAXSoil(on: root)
        addCAXCloth(on: root)
        addCAXBase(on: root)
        addCAXShadow(on: root)
        polishSoftTwineBoxMossCrestMaterials(on: root)
    }

    private static func addCAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwineBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAXStems(on root: SCNNode) {
        if root.childNode(withName: "htCAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwineBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwineBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAXBees(on root: SCNNode) {
        if root.childNode(withName: "htCAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwineBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAXDew(on root: SCNNode) {
        if root.childNode(withName: "htCAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwineBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwineBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwineBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAXStone(on root: SCNNode) {
        if root.childNode(withName: "htCAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwineBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwineBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwineBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAXBase(on root: SCNNode) {
        if root.childNode(withName: "htCAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwineBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwineBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwineBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
