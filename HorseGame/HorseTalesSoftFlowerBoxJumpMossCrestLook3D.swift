import SceneKit
import UIKit

/// Soft HT SoftFlowerBoxJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowerBoxJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMGBlooms(on: root)
        addFMGStems(on: root)
        addFMGLeaves(on: root)
        addFMGBees(on: root)
        addFMGDew(on: root)
        addFMGGrass(on: root)
        addFMGButterfly(on: root)
        addFMGStone(on: root)
        addFMGSoil(on: root)
        addFMGCloth(on: root)
        addFMGBase(on: root)
        addFMGShadow(on: root)
        polishSoftFlowerBoxJumpMossCrestMaterials(on: root)
    }

    private static func addFMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowerBoxJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMGStems(on root: SCNNode) {
        if root.childNode(withName: "htFMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowerBoxJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowerBoxJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMGBees(on root: SCNNode) {
        if root.childNode(withName: "htFMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowerBoxJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMGDew(on root: SCNNode) {
        if root.childNode(withName: "htFMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowerBoxJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowerBoxJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowerBoxJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMGStone(on root: SCNNode) {
        if root.childNode(withName: "htFMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowerBoxJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBoxJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBoxJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMGBase(on root: SCNNode) {
        if root.childNode(withName: "htFMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBoxJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlowerBoxJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowerBoxJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
