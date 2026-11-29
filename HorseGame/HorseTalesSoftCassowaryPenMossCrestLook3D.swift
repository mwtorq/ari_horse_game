import SceneKit
import UIKit

/// Soft HT SoftCassowaryPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCassowaryPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOCBlooms(on: root)
        addBOCStems(on: root)
        addBOCLeaves(on: root)
        addBOCBees(on: root)
        addBOCDew(on: root)
        addBOCGrass(on: root)
        addBOCButterfly(on: root)
        addBOCStone(on: root)
        addBOCSoil(on: root)
        addBOCCloth(on: root)
        addBOCBase(on: root)
        addBOCShadow(on: root)
        polishSoftCassowaryPenMossCrestMaterials(on: root)
    }

    private static func addBOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCassowaryPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOCStems(on root: SCNNode) {
        if root.childNode(withName: "htBOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCassowaryPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCassowaryPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOCBees(on root: SCNNode) {
        if root.childNode(withName: "htBOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCassowaryPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOCDew(on root: SCNNode) {
        if root.childNode(withName: "htBOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCassowaryPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCassowaryPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCassowaryPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOCStone(on root: SCNNode) {
        if root.childNode(withName: "htBOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCassowaryPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCassowaryPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCassowaryPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOCBase(on root: SCNNode) {
        if root.childNode(withName: "htBOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCassowaryPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCassowaryPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCassowaryPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
