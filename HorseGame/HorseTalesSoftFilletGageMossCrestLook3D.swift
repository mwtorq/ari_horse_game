import SceneKit
import UIKit

/// Soft HT SoftFilletGageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilletGageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGGBlooms(on: root)
        addEGGStems(on: root)
        addEGGLeaves(on: root)
        addEGGBees(on: root)
        addEGGDew(on: root)
        addEGGGrass(on: root)
        addEGGButterfly(on: root)
        addEGGStone(on: root)
        addEGGSoil(on: root)
        addEGGCloth(on: root)
        addEGGBase(on: root)
        addEGGShadow(on: root)
        polishSoftFilletGageMossCrestMaterials(on: root)
    }

    private static func addEGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilletGageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGGStems(on root: SCNNode) {
        if root.childNode(withName: "htEGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilletGageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilletGageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGGBees(on root: SCNNode) {
        if root.childNode(withName: "htEGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilletGageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGGDew(on root: SCNNode) {
        if root.childNode(withName: "htEGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilletGageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilletGageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilletGageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGGStone(on root: SCNNode) {
        if root.childNode(withName: "htEGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilletGageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFilletGageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFilletGageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGGBase(on root: SCNNode) {
        if root.childNode(withName: "htEGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFilletGageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFilletGageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilletGageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
