import SceneKit
import UIKit

/// Soft HT SoftLaurelClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEGBlooms(on: root)
        addJEGStems(on: root)
        addJEGLeaves(on: root)
        addJEGBees(on: root)
        addJEGDew(on: root)
        addJEGGrass(on: root)
        addJEGButterfly(on: root)
        addJEGStone(on: root)
        addJEGSoil(on: root)
        addJEGCloth(on: root)
        addJEGBase(on: root)
        addJEGShadow(on: root)
        polishSoftLaurelClockBarnMossCrestMaterials(on: root)
    }

    private static func addJEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEGStems(on root: SCNNode) {
        if root.childNode(withName: "htJEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEGBees(on root: SCNNode) {
        if root.childNode(withName: "htJEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEGDew(on root: SCNNode) {
        if root.childNode(withName: "htJEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEGStone(on root: SCNNode) {
        if root.childNode(withName: "htJEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEGBase(on root: SCNNode) {
        if root.childNode(withName: "htJEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
