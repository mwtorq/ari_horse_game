import SceneKit
import UIKit

/// Soft HT SoftBeechFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addExbBlooms(on: root)
        addExbStems(on: root)
        addExbLeaves(on: root)
        addExbBees(on: root)
        addExbDew(on: root)
        addExbGrass(on: root)
        addExbButterfly(on: root)
        addExbStone(on: root)
        addExbSoil(on: root)
        addExbCloth(on: root)
        addExbBase(on: root)
        addExbShadow(on: root)
        polishSoftBeechFernCrestMaterials(on: root)
    }

    private static func addExbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htExbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addExbStems(on root: SCNNode) {
        if root.childNode(withName: "htExbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addExbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htExbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addExbBees(on root: SCNNode) {
        if root.childNode(withName: "htExbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addExbDew(on root: SCNNode) {
        if root.childNode(withName: "htExbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addExbGrass(on root: SCNNode) {
        if root.childNode(withName: "htExbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addExbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htExbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addExbStone(on root: SCNNode) {
        if root.childNode(withName: "htExbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addExbSoil(on root: SCNNode) {
        if root.childNode(withName: "htExbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addExbCloth(on root: SCNNode) {
        if root.childNode(withName: "htExbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addExbBase(on root: SCNNode) {
        if root.childNode(withName: "htExbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addExbShadow(on root: SCNNode) {
        if root.childNode(withName: "htExbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htExbShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeechFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
