import SceneKit
import UIKit

/// Soft HT SoftShimejiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShimejiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZccBlooms(on: root)
        addZccStems(on: root)
        addZccLeaves(on: root)
        addZccBees(on: root)
        addZccDew(on: root)
        addZccGrass(on: root)
        addZccButterfly(on: root)
        addZccStone(on: root)
        addZccSoil(on: root)
        addZccCloth(on: root)
        addZccBase(on: root)
        addZccShadow(on: root)
        polishSoftShimejiCrestMaterials(on: root)
    }

    private static func addZccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShimejiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZccStems(on root: SCNNode) {
        if root.childNode(withName: "htZccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShimejiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShimejiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZccBees(on root: SCNNode) {
        if root.childNode(withName: "htZccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShimejiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZccDew(on root: SCNNode) {
        if root.childNode(withName: "htZccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShimejiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZccGrass(on root: SCNNode) {
        if root.childNode(withName: "htZccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShimejiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShimejiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZccStone(on root: SCNNode) {
        if root.childNode(withName: "htZccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShimejiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZccSoil(on root: SCNNode) {
        if root.childNode(withName: "htZccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimejiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZccCloth(on root: SCNNode) {
        if root.childNode(withName: "htZccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimejiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZccBase(on root: SCNNode) {
        if root.childNode(withName: "htZccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimejiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZccShadow(on root: SCNNode) {
        if root.childNode(withName: "htZccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZccShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShimejiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShimejiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
