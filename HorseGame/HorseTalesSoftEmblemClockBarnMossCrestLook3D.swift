import SceneKit
import UIKit

/// Soft HT SoftEmblemClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUGBlooms(on: root)
        addJUGStems(on: root)
        addJUGLeaves(on: root)
        addJUGBees(on: root)
        addJUGDew(on: root)
        addJUGGrass(on: root)
        addJUGButterfly(on: root)
        addJUGStone(on: root)
        addJUGSoil(on: root)
        addJUGCloth(on: root)
        addJUGBase(on: root)
        addJUGShadow(on: root)
        polishSoftEmblemClockBarnMossCrestMaterials(on: root)
    }

    private static func addJUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUGStems(on root: SCNNode) {
        if root.childNode(withName: "htJUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUGBees(on root: SCNNode) {
        if root.childNode(withName: "htJUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUGDew(on root: SCNNode) {
        if root.childNode(withName: "htJUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUGStone(on root: SCNNode) {
        if root.childNode(withName: "htJUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUGBase(on root: SCNNode) {
        if root.childNode(withName: "htJUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
