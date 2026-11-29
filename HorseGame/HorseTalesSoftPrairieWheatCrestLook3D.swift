import SceneKit
import UIKit

/// Soft HT SoftPrairieWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPwwBlooms(on: root)
        addPwwStems(on: root)
        addPwwLeaves(on: root)
        addPwwBees(on: root)
        addPwwDew(on: root)
        addPwwGrass(on: root)
        addPwwButterfly(on: root)
        addPwwStone(on: root)
        addPwwSoil(on: root)
        addPwwCloth(on: root)
        addPwwBase(on: root)
        addPwwShadow(on: root)
        polishSoftPrairieWheatCrestMaterials(on: root)
    }

    private static func addPwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwwStems(on root: SCNNode) {
        if root.childNode(withName: "htPwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPwwBees(on root: SCNNode) {
        if root.childNode(withName: "htPwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwwDew(on root: SCNNode) {
        if root.childNode(withName: "htPwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwwStone(on root: SCNNode) {
        if root.childNode(withName: "htPwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwwBase(on root: SCNNode) {
        if root.childNode(withName: "htPwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
