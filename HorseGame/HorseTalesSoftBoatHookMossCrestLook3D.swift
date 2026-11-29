import SceneKit
import UIKit

/// Soft HT SoftBoatHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoatHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmxBlooms(on: root)
        addHmxStems(on: root)
        addHmxLeaves(on: root)
        addHmxBees(on: root)
        addHmxDew(on: root)
        addHmxGrass(on: root)
        addHmxButterfly(on: root)
        addHmxStone(on: root)
        addHmxSoil(on: root)
        addHmxCloth(on: root)
        addHmxBase(on: root)
        addHmxShadow(on: root)
        polishSoftBoatHookMossCrestMaterials(on: root)
    }

    private static func addHmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoatHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmxStems(on root: SCNNode) {
        if root.childNode(withName: "htHmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoatHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoatHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmxBees(on root: SCNNode) {
        if root.childNode(withName: "htHmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoatHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmxDew(on root: SCNNode) {
        if root.childNode(withName: "htHmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoatHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoatHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoatHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmxStone(on root: SCNNode) {
        if root.childNode(withName: "htHmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoatHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoatHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoatHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmxBase(on root: SCNNode) {
        if root.childNode(withName: "htHmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoatHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmxShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoatHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoatHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
