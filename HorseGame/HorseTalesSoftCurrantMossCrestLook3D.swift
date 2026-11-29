import SceneKit
import UIKit

/// Soft HT SoftCurrantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurrantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHowBlooms(on: root)
        addHowStems(on: root)
        addHowLeaves(on: root)
        addHowBees(on: root)
        addHowDew(on: root)
        addHowGrass(on: root)
        addHowButterfly(on: root)
        addHowStone(on: root)
        addHowSoil(on: root)
        addHowCloth(on: root)
        addHowBase(on: root)
        addHowShadow(on: root)
        polishSoftCurrantMossCrestMaterials(on: root)
    }

    private static func addHowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurrantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHowStems(on root: SCNNode) {
        if root.childNode(withName: "htHowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurrantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurrantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHowBees(on root: SCNNode) {
        if root.childNode(withName: "htHowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurrantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHowDew(on root: SCNNode) {
        if root.childNode(withName: "htHowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurrantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHowGrass(on root: SCNNode) {
        if root.childNode(withName: "htHowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurrantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurrantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHowStone(on root: SCNNode) {
        if root.childNode(withName: "htHowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurrantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHowSoil(on root: SCNNode) {
        if root.childNode(withName: "htHowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCurrantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHowCloth(on root: SCNNode) {
        if root.childNode(withName: "htHowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCurrantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHowBase(on root: SCNNode) {
        if root.childNode(withName: "htHowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCurrantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHowShadow(on root: SCNNode) {
        if root.childNode(withName: "htHowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHowShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCurrantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurrantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
