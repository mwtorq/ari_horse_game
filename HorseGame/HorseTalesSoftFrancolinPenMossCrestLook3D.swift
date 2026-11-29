import SceneKit
import UIKit

/// Soft HT SoftFrancolinPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrancolinPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNKBlooms(on: root)
        addBNKStems(on: root)
        addBNKLeaves(on: root)
        addBNKBees(on: root)
        addBNKDew(on: root)
        addBNKGrass(on: root)
        addBNKButterfly(on: root)
        addBNKStone(on: root)
        addBNKSoil(on: root)
        addBNKCloth(on: root)
        addBNKBase(on: root)
        addBNKShadow(on: root)
        polishSoftFrancolinPenMossCrestMaterials(on: root)
    }

    private static func addBNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrancolinPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNKStems(on root: SCNNode) {
        if root.childNode(withName: "htBNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrancolinPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrancolinPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNKBees(on root: SCNNode) {
        if root.childNode(withName: "htBNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrancolinPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNKDew(on root: SCNNode) {
        if root.childNode(withName: "htBNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrancolinPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrancolinPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrancolinPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNKStone(on root: SCNNode) {
        if root.childNode(withName: "htBNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrancolinPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrancolinPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrancolinPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNKBase(on root: SCNNode) {
        if root.childNode(withName: "htBNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrancolinPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNKShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFrancolinPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrancolinPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
