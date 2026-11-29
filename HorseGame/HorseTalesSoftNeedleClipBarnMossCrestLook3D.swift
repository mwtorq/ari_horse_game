import SceneKit
import UIKit

/// Soft HT SoftNeedleClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDGBlooms(on: root)
        addKDGStems(on: root)
        addKDGLeaves(on: root)
        addKDGBees(on: root)
        addKDGDew(on: root)
        addKDGGrass(on: root)
        addKDGButterfly(on: root)
        addKDGStone(on: root)
        addKDGSoil(on: root)
        addKDGCloth(on: root)
        addKDGBase(on: root)
        addKDGShadow(on: root)
        polishSoftNeedleClipBarnMossCrestMaterials(on: root)
    }

    private static func addKDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDGStems(on root: SCNNode) {
        if root.childNode(withName: "htKDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDGBees(on root: SCNNode) {
        if root.childNode(withName: "htKDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDGDew(on root: SCNNode) {
        if root.childNode(withName: "htKDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDGStone(on root: SCNNode) {
        if root.childNode(withName: "htKDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDGBase(on root: SCNNode) {
        if root.childNode(withName: "htKDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
