import SceneKit
import UIKit

/// Soft HT SoftBirchWoodwartCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirchWoodwartCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbwBlooms(on: root)
        addCbwStems(on: root)
        addCbwLeaves(on: root)
        addCbwBees(on: root)
        addCbwDew(on: root)
        addCbwGrass(on: root)
        addCbwButterfly(on: root)
        addCbwStone(on: root)
        addCbwSoil(on: root)
        addCbwCloth(on: root)
        addCbwBase(on: root)
        addCbwShadow(on: root)
        polishSoftBirchWoodwartCrestMaterials(on: root)
    }

    private static func addCbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirchWoodwartCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbwStems(on root: SCNNode) {
        if root.childNode(withName: "htCbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirchWoodwartCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirchWoodwartCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbwBees(on root: SCNNode) {
        if root.childNode(withName: "htCbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirchWoodwartCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbwDew(on root: SCNNode) {
        if root.childNode(withName: "htCbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirchWoodwartCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirchWoodwartCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirchWoodwartCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbwStone(on root: SCNNode) {
        if root.childNode(withName: "htCbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirchWoodwartCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchWoodwartCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchWoodwartCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbwBase(on root: SCNNode) {
        if root.childNode(withName: "htCbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchWoodwartCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBirchWoodwartCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirchWoodwartCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
