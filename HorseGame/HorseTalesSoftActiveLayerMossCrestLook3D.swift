import SceneKit
import UIKit

/// Soft HT SoftActiveLayerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftActiveLayerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZamBlooms(on: root)
        addZamStems(on: root)
        addZamLeaves(on: root)
        addZamBees(on: root)
        addZamDew(on: root)
        addZamGrass(on: root)
        addZamButterfly(on: root)
        addZamStone(on: root)
        addZamSoil(on: root)
        addZamCloth(on: root)
        addZamBase(on: root)
        addZamShadow(on: root)
        polishSoftActiveLayerMossCrestMaterials(on: root)
    }

    private static func addZamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softActiveLayerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZamStems(on root: SCNNode) {
        if root.childNode(withName: "htZamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softActiveLayerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softActiveLayerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZamBees(on root: SCNNode) {
        if root.childNode(withName: "htZamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softActiveLayerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZamDew(on root: SCNNode) {
        if root.childNode(withName: "htZamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softActiveLayerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZamGrass(on root: SCNNode) {
        if root.childNode(withName: "htZamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softActiveLayerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softActiveLayerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZamStone(on root: SCNNode) {
        if root.childNode(withName: "htZamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softActiveLayerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZamSoil(on root: SCNNode) {
        if root.childNode(withName: "htZamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softActiveLayerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZamCloth(on root: SCNNode) {
        if root.childNode(withName: "htZamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softActiveLayerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZamBase(on root: SCNNode) {
        if root.childNode(withName: "htZamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softActiveLayerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZamShadow(on root: SCNNode) {
        if root.childNode(withName: "htZamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZamShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softActiveLayerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftActiveLayerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
