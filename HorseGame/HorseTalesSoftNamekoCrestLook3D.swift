import SceneKit
import UIKit

/// Soft HT SoftNamekoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNamekoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYccBlooms(on: root)
        addYccStems(on: root)
        addYccLeaves(on: root)
        addYccBees(on: root)
        addYccDew(on: root)
        addYccGrass(on: root)
        addYccButterfly(on: root)
        addYccStone(on: root)
        addYccSoil(on: root)
        addYccCloth(on: root)
        addYccBase(on: root)
        addYccShadow(on: root)
        polishSoftNamekoCrestMaterials(on: root)
    }

    private static func addYccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNamekoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYccStems(on root: SCNNode) {
        if root.childNode(withName: "htYccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNamekoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNamekoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYccBees(on root: SCNNode) {
        if root.childNode(withName: "htYccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNamekoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYccDew(on root: SCNNode) {
        if root.childNode(withName: "htYccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNamekoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYccGrass(on root: SCNNode) {
        if root.childNode(withName: "htYccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNamekoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNamekoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYccStone(on root: SCNNode) {
        if root.childNode(withName: "htYccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNamekoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYccSoil(on root: SCNNode) {
        if root.childNode(withName: "htYccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamekoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYccCloth(on root: SCNNode) {
        if root.childNode(withName: "htYccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamekoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYccBase(on root: SCNNode) {
        if root.childNode(withName: "htYccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamekoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYccShadow(on root: SCNNode) {
        if root.childNode(withName: "htYccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYccShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNamekoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNamekoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
