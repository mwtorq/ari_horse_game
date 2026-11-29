import SceneKit
import UIKit

/// Soft HT SoftThreadSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYWBlooms(on: root)
        addJYWStems(on: root)
        addJYWLeaves(on: root)
        addJYWBees(on: root)
        addJYWDew(on: root)
        addJYWGrass(on: root)
        addJYWButterfly(on: root)
        addJYWStone(on: root)
        addJYWSoil(on: root)
        addJYWCloth(on: root)
        addJYWBase(on: root)
        addJYWShadow(on: root)
        polishSoftThreadSprayMossCrestMaterials(on: root)
    }

    private static func addJYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYWStems(on root: SCNNode) {
        if root.childNode(withName: "htJYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYWBees(on root: SCNNode) {
        if root.childNode(withName: "htJYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYWDew(on root: SCNNode) {
        if root.childNode(withName: "htJYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYWStone(on root: SCNNode) {
        if root.childNode(withName: "htJYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYWBase(on root: SCNNode) {
        if root.childNode(withName: "htJYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
