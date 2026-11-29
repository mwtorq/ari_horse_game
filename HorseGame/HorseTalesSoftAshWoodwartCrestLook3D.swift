import SceneKit
import UIKit

/// Soft HT SoftAshWoodwartCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAshWoodwartCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEawBlooms(on: root)
        addEawStems(on: root)
        addEawLeaves(on: root)
        addEawBees(on: root)
        addEawDew(on: root)
        addEawGrass(on: root)
        addEawButterfly(on: root)
        addEawStone(on: root)
        addEawSoil(on: root)
        addEawCloth(on: root)
        addEawBase(on: root)
        addEawShadow(on: root)
        polishSoftAshWoodwartCrestMaterials(on: root)
    }

    private static func addEawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAshWoodwartCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEawStems(on root: SCNNode) {
        if root.childNode(withName: "htEawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAshWoodwartCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAshWoodwartCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEawBees(on root: SCNNode) {
        if root.childNode(withName: "htEawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAshWoodwartCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEawDew(on root: SCNNode) {
        if root.childNode(withName: "htEawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAshWoodwartCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEawGrass(on root: SCNNode) {
        if root.childNode(withName: "htEawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAshWoodwartCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAshWoodwartCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEawStone(on root: SCNNode) {
        if root.childNode(withName: "htEawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAshWoodwartCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEawSoil(on root: SCNNode) {
        if root.childNode(withName: "htEawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshWoodwartCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEawCloth(on root: SCNNode) {
        if root.childNode(withName: "htEawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshWoodwartCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEawBase(on root: SCNNode) {
        if root.childNode(withName: "htEawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshWoodwartCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEawShadow(on root: SCNNode) {
        if root.childNode(withName: "htEawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEawShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAshWoodwartCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAshWoodwartCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
