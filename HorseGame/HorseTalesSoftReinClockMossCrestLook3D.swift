import SceneKit
import UIKit

/// Soft HT SoftReinClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUZBlooms(on: root)
        addHUZStems(on: root)
        addHUZLeaves(on: root)
        addHUZBees(on: root)
        addHUZDew(on: root)
        addHUZGrass(on: root)
        addHUZButterfly(on: root)
        addHUZStone(on: root)
        addHUZSoil(on: root)
        addHUZCloth(on: root)
        addHUZBase(on: root)
        addHUZShadow(on: root)
        polishSoftReinClockMossCrestMaterials(on: root)
    }

    private static func addHUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUZStems(on root: SCNNode) {
        if root.childNode(withName: "htHUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUZBees(on root: SCNNode) {
        if root.childNode(withName: "htHUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUZDew(on root: SCNNode) {
        if root.childNode(withName: "htHUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUZStone(on root: SCNNode) {
        if root.childNode(withName: "htHUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUZBase(on root: SCNNode) {
        if root.childNode(withName: "htHUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
