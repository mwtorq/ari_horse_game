import SceneKit
import UIKit

/// Soft HT SoftCobbleRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCobbleRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEswBlooms(on: root)
        addEswStems(on: root)
        addEswLeaves(on: root)
        addEswBees(on: root)
        addEswDew(on: root)
        addEswGrass(on: root)
        addEswButterfly(on: root)
        addEswStone(on: root)
        addEswSoil(on: root)
        addEswCloth(on: root)
        addEswBase(on: root)
        addEswShadow(on: root)
        polishSoftCobbleRingMossCrestMaterials(on: root)
    }

    private static func addEswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCobbleRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEswStems(on root: SCNNode) {
        if root.childNode(withName: "htEswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCobbleRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCobbleRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEswBees(on root: SCNNode) {
        if root.childNode(withName: "htEswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCobbleRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEswDew(on root: SCNNode) {
        if root.childNode(withName: "htEswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCobbleRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEswGrass(on root: SCNNode) {
        if root.childNode(withName: "htEswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCobbleRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCobbleRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEswStone(on root: SCNNode) {
        if root.childNode(withName: "htEswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCobbleRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEswSoil(on root: SCNNode) {
        if root.childNode(withName: "htEswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEswCloth(on root: SCNNode) {
        if root.childNode(withName: "htEswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEswBase(on root: SCNNode) {
        if root.childNode(withName: "htEswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEswShadow(on root: SCNNode) {
        if root.childNode(withName: "htEswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEswShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCobbleRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCobbleRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
