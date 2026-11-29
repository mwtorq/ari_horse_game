import SceneKit
import UIKit

/// Soft HT SoftPrairieSpikeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieSpikeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPsjBlooms(on: root)
        addPsjStems(on: root)
        addPsjLeaves(on: root)
        addPsjBees(on: root)
        addPsjDew(on: root)
        addPsjGrass(on: root)
        addPsjButterfly(on: root)
        addPsjStone(on: root)
        addPsjSoil(on: root)
        addPsjCloth(on: root)
        addPsjBase(on: root)
        addPsjShadow(on: root)
        polishSoftPrairieSpikeCrestMaterials(on: root)
    }

    private static func addPsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieSpikeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsjStems(on root: SCNNode) {
        if root.childNode(withName: "htPsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieSpikeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieSpikeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsjBees(on root: SCNNode) {
        if root.childNode(withName: "htPsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieSpikeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsjDew(on root: SCNNode) {
        if root.childNode(withName: "htPsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieSpikeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieSpikeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieSpikeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsjStone(on root: SCNNode) {
        if root.childNode(withName: "htPsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieSpikeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieSpikeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieSpikeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsjBase(on root: SCNNode) {
        if root.childNode(withName: "htPsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieSpikeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieSpikeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieSpikeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
