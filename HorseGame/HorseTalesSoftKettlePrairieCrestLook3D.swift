import SceneKit
import UIKit

/// Soft HT SoftKettlePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKettlePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKtlBlooms(on: root)
        addKtlStems(on: root)
        addKtlLeaves(on: root)
        addKtlBees(on: root)
        addKtlDew(on: root)
        addKtlGrass(on: root)
        addKtlButterfly(on: root)
        addKtlStone(on: root)
        addKtlSoil(on: root)
        addKtlCloth(on: root)
        addKtlBase(on: root)
        addKtlShadow(on: root)
        polishSoftKettlePrairieCrestMaterials(on: root)
    }

    private static func addKtlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKtlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKettlePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtlStems(on root: SCNNode) {
        if root.childNode(withName: "htKtlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKettlePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKtlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKettlePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKtlBees(on root: SCNNode) {
        if root.childNode(withName: "htKtlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKettlePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtlDew(on root: SCNNode) {
        if root.childNode(withName: "htKtlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKettlePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKtlGrass(on root: SCNNode) {
        if root.childNode(withName: "htKtlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKettlePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKtlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKtlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKettlePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKtlStone(on root: SCNNode) {
        if root.childNode(withName: "htKtlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKettlePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKtlSoil(on root: SCNNode) {
        if root.childNode(withName: "htKtlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKettlePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtlCloth(on root: SCNNode) {
        if root.childNode(withName: "htKtlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKettlePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtlBase(on root: SCNNode) {
        if root.childNode(withName: "htKtlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKettlePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKtlShadow(on root: SCNNode) {
        if root.childNode(withName: "htKtlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKtlShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKettlePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKettlePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
