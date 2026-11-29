import SceneKit
import UIKit

/// Soft HT SoftPalsaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPalsaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUswBlooms(on: root)
        addUswStems(on: root)
        addUswLeaves(on: root)
        addUswBees(on: root)
        addUswDew(on: root)
        addUswGrass(on: root)
        addUswButterfly(on: root)
        addUswStone(on: root)
        addUswSoil(on: root)
        addUswCloth(on: root)
        addUswBase(on: root)
        addUswShadow(on: root)
        polishSoftPalsaMossCrestMaterials(on: root)
    }

    private static func addUswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPalsaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUswStems(on root: SCNNode) {
        if root.childNode(withName: "htUswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPalsaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPalsaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUswBees(on root: SCNNode) {
        if root.childNode(withName: "htUswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPalsaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUswDew(on root: SCNNode) {
        if root.childNode(withName: "htUswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPalsaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUswGrass(on root: SCNNode) {
        if root.childNode(withName: "htUswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPalsaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPalsaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUswStone(on root: SCNNode) {
        if root.childNode(withName: "htUswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPalsaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUswSoil(on root: SCNNode) {
        if root.childNode(withName: "htUswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPalsaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUswCloth(on root: SCNNode) {
        if root.childNode(withName: "htUswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPalsaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUswBase(on root: SCNNode) {
        if root.childNode(withName: "htUswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPalsaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUswShadow(on root: SCNNode) {
        if root.childNode(withName: "htUswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUswShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPalsaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPalsaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
