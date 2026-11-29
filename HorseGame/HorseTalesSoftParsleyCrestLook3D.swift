import SceneKit
import UIKit

/// Soft HT SoftParsleyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParsleyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPrtBlooms(on: root)
        addPrtStems(on: root)
        addPrtLeaves(on: root)
        addPrtBees(on: root)
        addPrtDew(on: root)
        addPrtGrass(on: root)
        addPrtButterfly(on: root)
        addPrtStone(on: root)
        addPrtSoil(on: root)
        addPrtCloth(on: root)
        addPrtBase(on: root)
        addPrtShadow(on: root)
        polishSoftParsleyCrestMaterials(on: root)
    }

    private static func addPrtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softParsleyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrtStems(on root: SCNNode) {
        if root.childNode(withName: "htPrtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softParsleyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softParsleyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrtBees(on root: SCNNode) {
        if root.childNode(withName: "htPrtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softParsleyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrtDew(on root: SCNNode) {
        if root.childNode(withName: "htPrtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softParsleyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrtGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softParsleyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softParsleyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrtStone(on root: SCNNode) {
        if root.childNode(withName: "htPrtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softParsleyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrtSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softParsleyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrtCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softParsleyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrtBase(on root: SCNNode) {
        if root.childNode(withName: "htPrtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softParsleyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrtShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrtShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softParsleyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParsleyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
