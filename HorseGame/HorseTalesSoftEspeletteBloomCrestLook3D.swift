import SceneKit
import UIKit

/// Soft HT SoftEspeletteBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEspeletteBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKyyBlooms(on: root)
        addKyyStems(on: root)
        addKyyLeaves(on: root)
        addKyyBees(on: root)
        addKyyDew(on: root)
        addKyyGrass(on: root)
        addKyyButterfly(on: root)
        addKyyStone(on: root)
        addKyySoil(on: root)
        addKyyCloth(on: root)
        addKyyBase(on: root)
        addKyyShadow(on: root)
        polishSoftEspeletteBloomCrestMaterials(on: root)
    }

    private static func addKyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEspeletteBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKyyStems(on root: SCNNode) {
        if root.childNode(withName: "htKyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEspeletteBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEspeletteBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKyyBees(on root: SCNNode) {
        if root.childNode(withName: "htKyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEspeletteBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKyyDew(on root: SCNNode) {
        if root.childNode(withName: "htKyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEspeletteBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htKyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEspeletteBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEspeletteBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKyyStone(on root: SCNNode) {
        if root.childNode(withName: "htKyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEspeletteBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKyySoil(on root: SCNNode) {
        if root.childNode(withName: "htKyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEspeletteBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htKyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEspeletteBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKyyBase(on root: SCNNode) {
        if root.childNode(withName: "htKyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEspeletteBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htKyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKyyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEspeletteBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEspeletteBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
