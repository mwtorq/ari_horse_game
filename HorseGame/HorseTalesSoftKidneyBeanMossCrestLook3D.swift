import SceneKit
import UIKit

/// Soft HT SoftKidneyBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKidneyBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABKBlooms(on: root)
        addABKStems(on: root)
        addABKLeaves(on: root)
        addABKBees(on: root)
        addABKDew(on: root)
        addABKGrass(on: root)
        addABKButterfly(on: root)
        addABKStone(on: root)
        addABKSoil(on: root)
        addABKCloth(on: root)
        addABKBase(on: root)
        addABKShadow(on: root)
        polishSoftKidneyBeanMossCrestMaterials(on: root)
    }

    private static func addABKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softKidneyBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABKStems(on root: SCNNode) {
        if root.childNode(withName: "htABKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softKidneyBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softKidneyBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABKBees(on root: SCNNode) {
        if root.childNode(withName: "htABKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softKidneyBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABKDew(on root: SCNNode) {
        if root.childNode(withName: "htABKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softKidneyBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABKGrass(on root: SCNNode) {
        if root.childNode(withName: "htABKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softKidneyBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softKidneyBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABKStone(on root: SCNNode) {
        if root.childNode(withName: "htABKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softKidneyBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABKSoil(on root: SCNNode) {
        if root.childNode(withName: "htABKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKidneyBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABKCloth(on root: SCNNode) {
        if root.childNode(withName: "htABKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKidneyBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABKBase(on root: SCNNode) {
        if root.childNode(withName: "htABKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKidneyBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABKShadow(on root: SCNNode) {
        if root.childNode(withName: "htABKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKidneyBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKidneyBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
