import SceneKit
import UIKit

/// Soft HT SoftOystercatcherNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOystercatcherNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMKBlooms(on: root)
        addBMKStems(on: root)
        addBMKLeaves(on: root)
        addBMKBees(on: root)
        addBMKDew(on: root)
        addBMKGrass(on: root)
        addBMKButterfly(on: root)
        addBMKStone(on: root)
        addBMKSoil(on: root)
        addBMKCloth(on: root)
        addBMKBase(on: root)
        addBMKShadow(on: root)
        polishSoftOystercatcherNestMossCrestMaterials(on: root)
    }

    private static func addBMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOystercatcherNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMKStems(on root: SCNNode) {
        if root.childNode(withName: "htBMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOystercatcherNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOystercatcherNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMKBees(on root: SCNNode) {
        if root.childNode(withName: "htBMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOystercatcherNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMKDew(on root: SCNNode) {
        if root.childNode(withName: "htBMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOystercatcherNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOystercatcherNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOystercatcherNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMKStone(on root: SCNNode) {
        if root.childNode(withName: "htBMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOystercatcherNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOystercatcherNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOystercatcherNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMKBase(on root: SCNNode) {
        if root.childNode(withName: "htBMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOystercatcherNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOystercatcherNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOystercatcherNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
