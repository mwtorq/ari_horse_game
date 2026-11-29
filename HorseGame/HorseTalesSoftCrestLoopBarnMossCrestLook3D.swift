import SceneKit
import UIKit

/// Soft HT SoftCrestLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVWBlooms(on: root)
        addJVWStems(on: root)
        addJVWLeaves(on: root)
        addJVWBees(on: root)
        addJVWDew(on: root)
        addJVWGrass(on: root)
        addJVWButterfly(on: root)
        addJVWStone(on: root)
        addJVWSoil(on: root)
        addJVWCloth(on: root)
        addJVWBase(on: root)
        addJVWShadow(on: root)
        polishSoftCrestLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVWStems(on root: SCNNode) {
        if root.childNode(withName: "htJVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVWBees(on root: SCNNode) {
        if root.childNode(withName: "htJVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVWDew(on root: SCNNode) {
        if root.childNode(withName: "htJVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVWStone(on root: SCNNode) {
        if root.childNode(withName: "htJVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVWBase(on root: SCNNode) {
        if root.childNode(withName: "htJVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrestLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
