import SceneKit
import UIKit

/// Soft HT SoftGogglesRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGogglesRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKZBlooms(on: root)
        addGKZStems(on: root)
        addGKZLeaves(on: root)
        addGKZBees(on: root)
        addGKZDew(on: root)
        addGKZGrass(on: root)
        addGKZButterfly(on: root)
        addGKZStone(on: root)
        addGKZSoil(on: root)
        addGKZCloth(on: root)
        addGKZBase(on: root)
        addGKZShadow(on: root)
        polishSoftGogglesRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGogglesRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKZStems(on root: SCNNode) {
        if root.childNode(withName: "htGKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGogglesRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGogglesRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKZBees(on root: SCNNode) {
        if root.childNode(withName: "htGKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGogglesRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKZDew(on root: SCNNode) {
        if root.childNode(withName: "htGKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGogglesRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGogglesRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGogglesRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKZStone(on root: SCNNode) {
        if root.childNode(withName: "htGKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGogglesRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGogglesRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGogglesRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKZBase(on root: SCNNode) {
        if root.childNode(withName: "htGKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGogglesRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGogglesRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGogglesRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
