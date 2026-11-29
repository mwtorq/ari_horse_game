import SceneKit
import UIKit

/// Soft HT SoftPadronCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadronCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPafBlooms(on: root)
        addPafStems(on: root)
        addPafLeaves(on: root)
        addPafBees(on: root)
        addPafDew(on: root)
        addPafGrass(on: root)
        addPafButterfly(on: root)
        addPafStone(on: root)
        addPafSoil(on: root)
        addPafCloth(on: root)
        addPafBase(on: root)
        addPafShadow(on: root)
        polishSoftPadronCrestMaterials(on: root)
    }

    private static func addPafBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPafBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadronCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPafStems(on root: SCNNode) {
        if root.childNode(withName: "htPafStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadronCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPafLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPafLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadronCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPafBees(on root: SCNNode) {
        if root.childNode(withName: "htPafBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadronCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPafDew(on root: SCNNode) {
        if root.childNode(withName: "htPafDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadronCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPafGrass(on root: SCNNode) {
        if root.childNode(withName: "htPafGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadronCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPafButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPafButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadronCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPafStone(on root: SCNNode) {
        if root.childNode(withName: "htPafStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadronCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPafSoil(on root: SCNNode) {
        if root.childNode(withName: "htPafSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadronCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPafCloth(on root: SCNNode) {
        if root.childNode(withName: "htPafCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadronCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPafBase(on root: SCNNode) {
        if root.childNode(withName: "htPafBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadronCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPafShadow(on root: SCNNode) {
        if root.childNode(withName: "htPafShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPafShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadronCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadronCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
