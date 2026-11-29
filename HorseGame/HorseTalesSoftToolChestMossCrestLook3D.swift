import SceneKit
import UIKit

/// Soft HT SoftToolChestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToolChestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYGBlooms(on: root)
        addCYGStems(on: root)
        addCYGLeaves(on: root)
        addCYGBees(on: root)
        addCYGDew(on: root)
        addCYGGrass(on: root)
        addCYGButterfly(on: root)
        addCYGStone(on: root)
        addCYGSoil(on: root)
        addCYGCloth(on: root)
        addCYGBase(on: root)
        addCYGShadow(on: root)
        polishSoftToolChestMossCrestMaterials(on: root)
    }

    private static func addCYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softToolChestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYGStems(on root: SCNNode) {
        if root.childNode(withName: "htCYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softToolChestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softToolChestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYGBees(on root: SCNNode) {
        if root.childNode(withName: "htCYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softToolChestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYGDew(on root: SCNNode) {
        if root.childNode(withName: "htCYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softToolChestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softToolChestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softToolChestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYGStone(on root: SCNNode) {
        if root.childNode(withName: "htCYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softToolChestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softToolChestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softToolChestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYGBase(on root: SCNNode) {
        if root.childNode(withName: "htCYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softToolChestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softToolChestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToolChestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
