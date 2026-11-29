import SceneKit
import UIKit

/// Soft HT SoftWinterSavoryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterSavoryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWswBlooms(on: root)
        addWswStems(on: root)
        addWswLeaves(on: root)
        addWswBees(on: root)
        addWswDew(on: root)
        addWswGrass(on: root)
        addWswButterfly(on: root)
        addWswStone(on: root)
        addWswSoil(on: root)
        addWswCloth(on: root)
        addWswBase(on: root)
        addWswShadow(on: root)
        polishSoftWinterSavoryCrestMaterials(on: root)
    }

    private static func addWswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterSavoryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWswStems(on root: SCNNode) {
        if root.childNode(withName: "htWswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterSavoryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterSavoryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWswBees(on root: SCNNode) {
        if root.childNode(withName: "htWswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterSavoryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWswDew(on root: SCNNode) {
        if root.childNode(withName: "htWswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterSavoryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWswGrass(on root: SCNNode) {
        if root.childNode(withName: "htWswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterSavoryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterSavoryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWswStone(on root: SCNNode) {
        if root.childNode(withName: "htWswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterSavoryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWswSoil(on root: SCNNode) {
        if root.childNode(withName: "htWswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWinterSavoryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWswCloth(on root: SCNNode) {
        if root.childNode(withName: "htWswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWinterSavoryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWswBase(on root: SCNNode) {
        if root.childNode(withName: "htWswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWinterSavoryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWswShadow(on root: SCNNode) {
        if root.childNode(withName: "htWswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWswShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWinterSavoryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterSavoryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
