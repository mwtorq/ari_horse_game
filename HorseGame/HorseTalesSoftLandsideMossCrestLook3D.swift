import SceneKit
import UIKit

/// Soft HT SoftLandsideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLandsideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAGBlooms(on: root)
        addCAGStems(on: root)
        addCAGLeaves(on: root)
        addCAGBees(on: root)
        addCAGDew(on: root)
        addCAGGrass(on: root)
        addCAGButterfly(on: root)
        addCAGStone(on: root)
        addCAGSoil(on: root)
        addCAGCloth(on: root)
        addCAGBase(on: root)
        addCAGShadow(on: root)
        polishSoftLandsideMossCrestMaterials(on: root)
    }

    private static func addCAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLandsideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAGStems(on root: SCNNode) {
        if root.childNode(withName: "htCAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLandsideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLandsideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAGBees(on root: SCNNode) {
        if root.childNode(withName: "htCAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLandsideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAGDew(on root: SCNNode) {
        if root.childNode(withName: "htCAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLandsideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLandsideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLandsideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAGStone(on root: SCNNode) {
        if root.childNode(withName: "htCAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLandsideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLandsideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLandsideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAGBase(on root: SCNNode) {
        if root.childNode(withName: "htCAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLandsideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLandsideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLandsideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
