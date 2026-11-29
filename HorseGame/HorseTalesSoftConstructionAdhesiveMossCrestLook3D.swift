import SceneKit
import UIKit

/// Soft HT SoftConstructionAdhesiveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConstructionAdhesiveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFWBlooms(on: root)
        addDFWStems(on: root)
        addDFWLeaves(on: root)
        addDFWBees(on: root)
        addDFWDew(on: root)
        addDFWGrass(on: root)
        addDFWButterfly(on: root)
        addDFWStone(on: root)
        addDFWSoil(on: root)
        addDFWCloth(on: root)
        addDFWBase(on: root)
        addDFWShadow(on: root)
        polishSoftConstructionAdhesiveMossCrestMaterials(on: root)
    }

    private static func addDFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softConstructionAdhesiveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFWStems(on root: SCNNode) {
        if root.childNode(withName: "htDFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softConstructionAdhesiveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softConstructionAdhesiveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFWBees(on root: SCNNode) {
        if root.childNode(withName: "htDFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softConstructionAdhesiveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFWDew(on root: SCNNode) {
        if root.childNode(withName: "htDFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softConstructionAdhesiveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softConstructionAdhesiveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softConstructionAdhesiveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFWStone(on root: SCNNode) {
        if root.childNode(withName: "htDFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softConstructionAdhesiveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConstructionAdhesiveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConstructionAdhesiveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFWBase(on root: SCNNode) {
        if root.childNode(withName: "htDFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConstructionAdhesiveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConstructionAdhesiveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConstructionAdhesiveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
