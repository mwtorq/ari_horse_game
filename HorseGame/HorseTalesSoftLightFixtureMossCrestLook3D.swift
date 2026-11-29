import SceneKit
import UIKit

/// Soft HT SoftLightFixtureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLightFixtureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVGBlooms(on: root)
        addAVGStems(on: root)
        addAVGLeaves(on: root)
        addAVGBees(on: root)
        addAVGDew(on: root)
        addAVGGrass(on: root)
        addAVGButterfly(on: root)
        addAVGStone(on: root)
        addAVGSoil(on: root)
        addAVGCloth(on: root)
        addAVGBase(on: root)
        addAVGShadow(on: root)
        polishSoftLightFixtureMossCrestMaterials(on: root)
    }

    private static func addAVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLightFixtureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVGStems(on root: SCNNode) {
        if root.childNode(withName: "htAVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLightFixtureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLightFixtureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVGBees(on root: SCNNode) {
        if root.childNode(withName: "htAVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLightFixtureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVGDew(on root: SCNNode) {
        if root.childNode(withName: "htAVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLightFixtureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLightFixtureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLightFixtureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVGStone(on root: SCNNode) {
        if root.childNode(withName: "htAVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLightFixtureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLightFixtureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLightFixtureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVGBase(on root: SCNNode) {
        if root.childNode(withName: "htAVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLightFixtureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLightFixtureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLightFixtureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
