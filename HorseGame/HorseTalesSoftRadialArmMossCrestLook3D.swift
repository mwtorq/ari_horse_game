import SceneKit
import UIKit

/// Soft HT SoftRadialArmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadialArmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDKBlooms(on: root)
        addDDKStems(on: root)
        addDDKLeaves(on: root)
        addDDKBees(on: root)
        addDDKDew(on: root)
        addDDKGrass(on: root)
        addDDKButterfly(on: root)
        addDDKStone(on: root)
        addDDKSoil(on: root)
        addDDKCloth(on: root)
        addDDKBase(on: root)
        addDDKShadow(on: root)
        polishSoftRadialArmMossCrestMaterials(on: root)
    }

    private static func addDDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadialArmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDKStems(on root: SCNNode) {
        if root.childNode(withName: "htDDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadialArmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadialArmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDKBees(on root: SCNNode) {
        if root.childNode(withName: "htDDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadialArmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDKDew(on root: SCNNode) {
        if root.childNode(withName: "htDDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadialArmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadialArmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadialArmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDKStone(on root: SCNNode) {
        if root.childNode(withName: "htDDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadialArmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRadialArmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRadialArmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDKBase(on root: SCNNode) {
        if root.childNode(withName: "htDDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRadialArmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRadialArmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadialArmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
