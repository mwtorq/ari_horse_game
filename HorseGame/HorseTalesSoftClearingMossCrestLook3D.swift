import SceneKit
import UIKit

/// Soft HT SoftClearingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClearingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addClgBlooms(on: root)
        addClgStems(on: root)
        addClgLeaves(on: root)
        addClgBees(on: root)
        addClgDew(on: root)
        addClgGrass(on: root)
        addClgButterfly(on: root)
        addClgStone(on: root)
        addClgSoil(on: root)
        addClgCloth(on: root)
        addClgBase(on: root)
        addClgShadow(on: root)
        polishSoftClearingMossCrestMaterials(on: root)
    }

    private static func addClgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softClearingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClgStems(on root: SCNNode) {
        if root.childNode(withName: "htClgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softClearingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softClearingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClgBees(on root: SCNNode) {
        if root.childNode(withName: "htClgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softClearingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClgDew(on root: SCNNode) {
        if root.childNode(withName: "htClgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softClearingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClgGrass(on root: SCNNode) {
        if root.childNode(withName: "htClgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softClearingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softClearingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClgStone(on root: SCNNode) {
        if root.childNode(withName: "htClgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softClearingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClgSoil(on root: SCNNode) {
        if root.childNode(withName: "htClgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClearingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClgCloth(on root: SCNNode) {
        if root.childNode(withName: "htClgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClearingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClgBase(on root: SCNNode) {
        if root.childNode(withName: "htClgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClearingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClgShadow(on root: SCNNode) {
        if root.childNode(withName: "htClgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClearingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClearingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
