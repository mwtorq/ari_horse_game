import SceneKit
import UIKit

/// Soft HT SoftBananaBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBananaBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVyyBlooms(on: root)
        addVyyStems(on: root)
        addVyyLeaves(on: root)
        addVyyBees(on: root)
        addVyyDew(on: root)
        addVyyGrass(on: root)
        addVyyButterfly(on: root)
        addVyyStone(on: root)
        addVyySoil(on: root)
        addVyyCloth(on: root)
        addVyyBase(on: root)
        addVyyShadow(on: root)
        polishSoftBananaBloomCrestMaterials(on: root)
    }

    private static func addVyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBananaBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyyStems(on root: SCNNode) {
        if root.childNode(withName: "htVyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBananaBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBananaBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVyyBees(on root: SCNNode) {
        if root.childNode(withName: "htVyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBananaBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyyDew(on root: SCNNode) {
        if root.childNode(withName: "htVyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBananaBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htVyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBananaBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBananaBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyyStone(on root: SCNNode) {
        if root.childNode(withName: "htVyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBananaBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyySoil(on root: SCNNode) {
        if root.childNode(withName: "htVyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBananaBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htVyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBananaBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyyBase(on root: SCNNode) {
        if root.childNode(withName: "htVyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBananaBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htVyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBananaBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBananaBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
