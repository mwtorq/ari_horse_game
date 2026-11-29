import SceneKit
import UIKit

/// Soft HT SoftManureLagoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureLagoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYWBlooms(on: root)
        addGYWStems(on: root)
        addGYWLeaves(on: root)
        addGYWBees(on: root)
        addGYWDew(on: root)
        addGYWGrass(on: root)
        addGYWButterfly(on: root)
        addGYWStone(on: root)
        addGYWSoil(on: root)
        addGYWCloth(on: root)
        addGYWBase(on: root)
        addGYWShadow(on: root)
        polishSoftManureLagoonMossCrestMaterials(on: root)
    }

    private static func addGYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureLagoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYWStems(on root: SCNNode) {
        if root.childNode(withName: "htGYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureLagoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureLagoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYWBees(on root: SCNNode) {
        if root.childNode(withName: "htGYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureLagoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYWDew(on root: SCNNode) {
        if root.childNode(withName: "htGYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureLagoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureLagoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureLagoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYWStone(on root: SCNNode) {
        if root.childNode(withName: "htGYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureLagoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureLagoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureLagoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYWBase(on root: SCNNode) {
        if root.childNode(withName: "htGYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureLagoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureLagoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureLagoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
