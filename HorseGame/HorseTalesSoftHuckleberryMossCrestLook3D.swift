import SceneKit
import UIKit

/// Soft HT SoftHuckleberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHuckleberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKowBlooms(on: root)
        addKowStems(on: root)
        addKowLeaves(on: root)
        addKowBees(on: root)
        addKowDew(on: root)
        addKowGrass(on: root)
        addKowButterfly(on: root)
        addKowStone(on: root)
        addKowSoil(on: root)
        addKowCloth(on: root)
        addKowBase(on: root)
        addKowShadow(on: root)
        polishSoftHuckleberryMossCrestMaterials(on: root)
    }

    private static func addKowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHuckleberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKowStems(on root: SCNNode) {
        if root.childNode(withName: "htKowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHuckleberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHuckleberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKowBees(on root: SCNNode) {
        if root.childNode(withName: "htKowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHuckleberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKowDew(on root: SCNNode) {
        if root.childNode(withName: "htKowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHuckleberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKowGrass(on root: SCNNode) {
        if root.childNode(withName: "htKowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHuckleberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHuckleberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKowStone(on root: SCNNode) {
        if root.childNode(withName: "htKowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHuckleberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKowSoil(on root: SCNNode) {
        if root.childNode(withName: "htKowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHuckleberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKowCloth(on root: SCNNode) {
        if root.childNode(withName: "htKowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHuckleberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKowBase(on root: SCNNode) {
        if root.childNode(withName: "htKowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHuckleberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKowShadow(on root: SCNNode) {
        if root.childNode(withName: "htKowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKowShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHuckleberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHuckleberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
