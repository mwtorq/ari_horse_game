import SceneKit
import UIKit

/// Soft HT SoftCoreSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXQBlooms(on: root)
        addJXQStems(on: root)
        addJXQLeaves(on: root)
        addJXQBees(on: root)
        addJXQDew(on: root)
        addJXQGrass(on: root)
        addJXQButterfly(on: root)
        addJXQStone(on: root)
        addJXQSoil(on: root)
        addJXQCloth(on: root)
        addJXQBase(on: root)
        addJXQShadow(on: root)
        polishSoftCoreSprayMossCrestMaterials(on: root)
    }

    private static func addJXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXQStems(on root: SCNNode) {
        if root.childNode(withName: "htJXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXQBees(on root: SCNNode) {
        if root.childNode(withName: "htJXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXQDew(on root: SCNNode) {
        if root.childNode(withName: "htJXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXQStone(on root: SCNNode) {
        if root.childNode(withName: "htJXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXQBase(on root: SCNNode) {
        if root.childNode(withName: "htJXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
