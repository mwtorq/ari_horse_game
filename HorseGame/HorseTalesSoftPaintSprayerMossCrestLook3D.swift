import SceneKit
import UIKit

/// Soft HT SoftPaintSprayerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintSprayerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHVBlooms(on: root)
        addDHVStems(on: root)
        addDHVLeaves(on: root)
        addDHVBees(on: root)
        addDHVDew(on: root)
        addDHVGrass(on: root)
        addDHVButterfly(on: root)
        addDHVStone(on: root)
        addDHVSoil(on: root)
        addDHVCloth(on: root)
        addDHVBase(on: root)
        addDHVShadow(on: root)
        polishSoftPaintSprayerMossCrestMaterials(on: root)
    }

    private static func addDHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintSprayerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHVStems(on root: SCNNode) {
        if root.childNode(withName: "htDHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintSprayerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintSprayerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHVBees(on root: SCNNode) {
        if root.childNode(withName: "htDHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintSprayerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHVDew(on root: SCNNode) {
        if root.childNode(withName: "htDHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintSprayerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintSprayerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintSprayerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHVStone(on root: SCNNode) {
        if root.childNode(withName: "htDHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintSprayerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaintSprayerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaintSprayerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHVBase(on root: SCNNode) {
        if root.childNode(withName: "htDHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaintSprayerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaintSprayerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintSprayerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
