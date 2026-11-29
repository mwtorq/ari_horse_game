import SceneKit
import UIKit

/// Soft HT SoftCGAFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCGAFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXWBlooms(on: root)
        addEXWStems(on: root)
        addEXWLeaves(on: root)
        addEXWBees(on: root)
        addEXWDew(on: root)
        addEXWGrass(on: root)
        addEXWButterfly(on: root)
        addEXWStone(on: root)
        addEXWSoil(on: root)
        addEXWCloth(on: root)
        addEXWBase(on: root)
        addEXWShadow(on: root)
        polishSoftCGAFittingMossCrestMaterials(on: root)
    }

    private static func addEXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCGAFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXWStems(on root: SCNNode) {
        if root.childNode(withName: "htEXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCGAFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCGAFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXWBees(on root: SCNNode) {
        if root.childNode(withName: "htEXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCGAFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXWDew(on root: SCNNode) {
        if root.childNode(withName: "htEXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCGAFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCGAFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCGAFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXWStone(on root: SCNNode) {
        if root.childNode(withName: "htEXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCGAFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCGAFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCGAFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXWBase(on root: SCNNode) {
        if root.childNode(withName: "htEXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCGAFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCGAFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCGAFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
