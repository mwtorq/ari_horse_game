import SceneKit
import UIKit

/// Soft HT SoftPennantHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVGBlooms(on: root)
        addIVGStems(on: root)
        addIVGLeaves(on: root)
        addIVGBees(on: root)
        addIVGDew(on: root)
        addIVGGrass(on: root)
        addIVGButterfly(on: root)
        addIVGStone(on: root)
        addIVGSoil(on: root)
        addIVGCloth(on: root)
        addIVGBase(on: root)
        addIVGShadow(on: root)
        polishSoftPennantHookBarnMossCrestMaterials(on: root)
    }

    private static func addIVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVGStems(on root: SCNNode) {
        if root.childNode(withName: "htIVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVGBees(on root: SCNNode) {
        if root.childNode(withName: "htIVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVGDew(on root: SCNNode) {
        if root.childNode(withName: "htIVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVGStone(on root: SCNNode) {
        if root.childNode(withName: "htIVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVGBase(on root: SCNNode) {
        if root.childNode(withName: "htIVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
