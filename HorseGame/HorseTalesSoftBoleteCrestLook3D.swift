import SceneKit
import UIKit

/// Soft HT SoftBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBolBlooms(on: root)
        addBolStems(on: root)
        addBolLeaves(on: root)
        addBolBees(on: root)
        addBolDew(on: root)
        addBolGrass(on: root)
        addBolButterfly(on: root)
        addBolStone(on: root)
        addBolSoil(on: root)
        addBolCloth(on: root)
        addBolBase(on: root)
        addBolShadow(on: root)
        polishSoftBoleteCrestMaterials(on: root)
    }

    private static func addBolBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBolBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBolStems(on root: SCNNode) {
        if root.childNode(withName: "htBolStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBolLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBolLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBolBees(on root: SCNNode) {
        if root.childNode(withName: "htBolBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBolDew(on root: SCNNode) {
        if root.childNode(withName: "htBolDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBolGrass(on root: SCNNode) {
        if root.childNode(withName: "htBolGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBolButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBolButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBolStone(on root: SCNNode) {
        if root.childNode(withName: "htBolStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBolSoil(on root: SCNNode) {
        if root.childNode(withName: "htBolSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBolCloth(on root: SCNNode) {
        if root.childNode(withName: "htBolCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBolBase(on root: SCNNode) {
        if root.childNode(withName: "htBolBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBolShadow(on root: SCNNode) {
        if root.childNode(withName: "htBolShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBolShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
