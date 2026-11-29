import SceneKit
import UIKit

/// Soft HT SoftKingPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQEBlooms(on: root)
        addBQEStems(on: root)
        addBQELeaves(on: root)
        addBQEBees(on: root)
        addBQEDew(on: root)
        addBQEGrass(on: root)
        addBQEButterfly(on: root)
        addBQEStone(on: root)
        addBQESoil(on: root)
        addBQECloth(on: root)
        addBQEBase(on: root)
        addBQEShadow(on: root)
        polishSoftKingPigeonMossCrestMaterials(on: root)
    }

    private static func addBQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQEStems(on root: SCNNode) {
        if root.childNode(withName: "htBQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQELeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQEBees(on root: SCNNode) {
        if root.childNode(withName: "htBQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQEDew(on root: SCNNode) {
        if root.childNode(withName: "htBQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQEStone(on root: SCNNode) {
        if root.childNode(withName: "htBQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQESoil(on root: SCNNode) {
        if root.childNode(withName: "htBQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQESoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQECloth(on root: SCNNode) {
        if root.childNode(withName: "htBQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQECloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQEBase(on root: SCNNode) {
        if root.childNode(withName: "htBQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQEShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
