import SceneKit
import UIKit

/// Soft HT SoftSeracMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeracMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKswBlooms(on: root)
        addKswStems(on: root)
        addKswLeaves(on: root)
        addKswBees(on: root)
        addKswDew(on: root)
        addKswGrass(on: root)
        addKswButterfly(on: root)
        addKswStone(on: root)
        addKswSoil(on: root)
        addKswCloth(on: root)
        addKswBase(on: root)
        addKswShadow(on: root)
        polishSoftSeracMossCrestMaterials(on: root)
    }

    private static func addKswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeracMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKswStems(on root: SCNNode) {
        if root.childNode(withName: "htKswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeracMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeracMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKswBees(on root: SCNNode) {
        if root.childNode(withName: "htKswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeracMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKswDew(on root: SCNNode) {
        if root.childNode(withName: "htKswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeracMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKswGrass(on root: SCNNode) {
        if root.childNode(withName: "htKswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeracMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeracMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKswStone(on root: SCNNode) {
        if root.childNode(withName: "htKswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeracMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKswSoil(on root: SCNNode) {
        if root.childNode(withName: "htKswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeracMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKswCloth(on root: SCNNode) {
        if root.childNode(withName: "htKswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeracMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKswBase(on root: SCNNode) {
        if root.childNode(withName: "htKswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeracMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKswShadow(on root: SCNNode) {
        if root.childNode(withName: "htKswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKswShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeracMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeracMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
