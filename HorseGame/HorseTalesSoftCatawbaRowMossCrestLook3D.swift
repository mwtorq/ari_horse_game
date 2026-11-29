import SceneKit
import UIKit

/// Soft HT SoftCatawbaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatawbaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMGBlooms(on: root)
        addAMGStems(on: root)
        addAMGLeaves(on: root)
        addAMGBees(on: root)
        addAMGDew(on: root)
        addAMGGrass(on: root)
        addAMGButterfly(on: root)
        addAMGStone(on: root)
        addAMGSoil(on: root)
        addAMGCloth(on: root)
        addAMGBase(on: root)
        addAMGShadow(on: root)
        polishSoftCatawbaRowMossCrestMaterials(on: root)
    }

    private static func addAMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatawbaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMGStems(on root: SCNNode) {
        if root.childNode(withName: "htAMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatawbaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatawbaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMGBees(on root: SCNNode) {
        if root.childNode(withName: "htAMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatawbaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMGDew(on root: SCNNode) {
        if root.childNode(withName: "htAMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatawbaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatawbaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatawbaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMGStone(on root: SCNNode) {
        if root.childNode(withName: "htAMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatawbaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCatawbaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCatawbaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMGBase(on root: SCNNode) {
        if root.childNode(withName: "htAMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCatawbaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCatawbaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatawbaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
