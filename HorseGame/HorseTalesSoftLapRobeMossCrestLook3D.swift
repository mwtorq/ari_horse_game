import SceneKit
import UIKit

/// Soft HT SoftLapRobeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLapRobeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWPBlooms(on: root)
        addBWPStems(on: root)
        addBWPLeaves(on: root)
        addBWPBees(on: root)
        addBWPDew(on: root)
        addBWPGrass(on: root)
        addBWPButterfly(on: root)
        addBWPStone(on: root)
        addBWPSoil(on: root)
        addBWPCloth(on: root)
        addBWPBase(on: root)
        addBWPShadow(on: root)
        polishSoftLapRobeMossCrestMaterials(on: root)
    }

    private static func addBWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLapRobeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWPStems(on root: SCNNode) {
        if root.childNode(withName: "htBWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLapRobeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLapRobeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWPBees(on root: SCNNode) {
        if root.childNode(withName: "htBWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLapRobeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWPDew(on root: SCNNode) {
        if root.childNode(withName: "htBWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLapRobeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLapRobeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLapRobeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWPStone(on root: SCNNode) {
        if root.childNode(withName: "htBWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLapRobeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLapRobeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLapRobeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWPBase(on root: SCNNode) {
        if root.childNode(withName: "htBWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLapRobeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLapRobeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLapRobeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
