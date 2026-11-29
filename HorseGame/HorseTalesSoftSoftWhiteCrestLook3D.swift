import SceneKit
import UIKit

/// Soft HT SoftSoftWhiteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftWhiteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSwoBlooms(on: root)
        addSwoStems(on: root)
        addSwoLeaves(on: root)
        addSwoBees(on: root)
        addSwoDew(on: root)
        addSwoGrass(on: root)
        addSwoButterfly(on: root)
        addSwoStone(on: root)
        addSwoSoil(on: root)
        addSwoCloth(on: root)
        addSwoBase(on: root)
        addSwoShadow(on: root)
        polishSoftSoftWhiteCrestMaterials(on: root)
    }

    private static func addSwoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftWhiteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwoStems(on root: SCNNode) {
        if root.childNode(withName: "htSwoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftWhiteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftWhiteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwoBees(on root: SCNNode) {
        if root.childNode(withName: "htSwoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftWhiteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwoDew(on root: SCNNode) {
        if root.childNode(withName: "htSwoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftWhiteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftWhiteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftWhiteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwoStone(on root: SCNNode) {
        if root.childNode(withName: "htSwoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftWhiteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftWhiteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftWhiteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwoBase(on root: SCNNode) {
        if root.childNode(withName: "htSwoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftWhiteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoftWhiteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftWhiteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
