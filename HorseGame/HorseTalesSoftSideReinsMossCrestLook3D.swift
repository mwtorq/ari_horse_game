import SceneKit
import UIKit

/// Soft HT SoftSideReinsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideReinsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbfBlooms(on: root)
        addAbfStems(on: root)
        addAbfLeaves(on: root)
        addAbfBees(on: root)
        addAbfDew(on: root)
        addAbfGrass(on: root)
        addAbfButterfly(on: root)
        addAbfStone(on: root)
        addAbfSoil(on: root)
        addAbfCloth(on: root)
        addAbfBase(on: root)
        addAbfShadow(on: root)
        polishSoftSideReinsMossCrestMaterials(on: root)
    }

    private static func addAbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideReinsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbfStems(on root: SCNNode) {
        if root.childNode(withName: "htAbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideReinsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideReinsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbfBees(on root: SCNNode) {
        if root.childNode(withName: "htAbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideReinsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbfDew(on root: SCNNode) {
        if root.childNode(withName: "htAbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideReinsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideReinsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideReinsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbfStone(on root: SCNNode) {
        if root.childNode(withName: "htAbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideReinsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbfBase(on root: SCNNode) {
        if root.childNode(withName: "htAbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbfShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideReinsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
