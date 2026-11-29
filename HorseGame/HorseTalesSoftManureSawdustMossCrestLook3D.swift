import SceneKit
import UIKit

/// Soft HT SoftManureSawdustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureSawdustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYMBlooms(on: root)
        addGYMStems(on: root)
        addGYMLeaves(on: root)
        addGYMBees(on: root)
        addGYMDew(on: root)
        addGYMGrass(on: root)
        addGYMButterfly(on: root)
        addGYMStone(on: root)
        addGYMSoil(on: root)
        addGYMCloth(on: root)
        addGYMBase(on: root)
        addGYMShadow(on: root)
        polishSoftManureSawdustMossCrestMaterials(on: root)
    }

    private static func addGYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureSawdustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYMStems(on root: SCNNode) {
        if root.childNode(withName: "htGYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureSawdustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureSawdustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYMBees(on root: SCNNode) {
        if root.childNode(withName: "htGYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureSawdustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYMDew(on root: SCNNode) {
        if root.childNode(withName: "htGYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureSawdustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureSawdustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureSawdustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYMStone(on root: SCNNode) {
        if root.childNode(withName: "htGYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureSawdustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureSawdustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureSawdustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYMBase(on root: SCNNode) {
        if root.childNode(withName: "htGYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureSawdustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureSawdustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureSawdustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
