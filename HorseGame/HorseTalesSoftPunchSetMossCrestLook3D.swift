import SceneKit
import UIKit

/// Soft HT SoftPunchSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPunchSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQibBlooms(on: root)
        addQibStems(on: root)
        addQibLeaves(on: root)
        addQibBees(on: root)
        addQibDew(on: root)
        addQibGrass(on: root)
        addQibButterfly(on: root)
        addQibStone(on: root)
        addQibSoil(on: root)
        addQibCloth(on: root)
        addQibBase(on: root)
        addQibShadow(on: root)
        polishSoftPunchSetMossCrestMaterials(on: root)
    }

    private static func addQibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPunchSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQibStems(on root: SCNNode) {
        if root.childNode(withName: "htQibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPunchSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPunchSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQibBees(on root: SCNNode) {
        if root.childNode(withName: "htQibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPunchSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQibDew(on root: SCNNode) {
        if root.childNode(withName: "htQibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPunchSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQibGrass(on root: SCNNode) {
        if root.childNode(withName: "htQibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPunchSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPunchSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQibStone(on root: SCNNode) {
        if root.childNode(withName: "htQibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPunchSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQibSoil(on root: SCNNode) {
        if root.childNode(withName: "htQibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPunchSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQibCloth(on root: SCNNode) {
        if root.childNode(withName: "htQibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPunchSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQibBase(on root: SCNNode) {
        if root.childNode(withName: "htQibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPunchSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQibShadow(on root: SCNNode) {
        if root.childNode(withName: "htQibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQibShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPunchSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPunchSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
