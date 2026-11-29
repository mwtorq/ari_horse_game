import SceneKit
import UIKit

/// Soft HT SoftCricketCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCricketCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGUBlooms(on: root)
        addBGUStems(on: root)
        addBGULeaves(on: root)
        addBGUBees(on: root)
        addBGUDew(on: root)
        addBGUGrass(on: root)
        addBGUButterfly(on: root)
        addBGUStone(on: root)
        addBGUSoil(on: root)
        addBGUCloth(on: root)
        addBGUBase(on: root)
        addBGUShadow(on: root)
        polishSoftCricketCageMossCrestMaterials(on: root)
    }

    private static func addBGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCricketCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGUStems(on root: SCNNode) {
        if root.childNode(withName: "htBGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCricketCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCricketCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGUBees(on root: SCNNode) {
        if root.childNode(withName: "htBGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCricketCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGUDew(on root: SCNNode) {
        if root.childNode(withName: "htBGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCricketCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCricketCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCricketCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGUStone(on root: SCNNode) {
        if root.childNode(withName: "htBGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCricketCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCricketCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCricketCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGUBase(on root: SCNNode) {
        if root.childNode(withName: "htBGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCricketCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCricketCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCricketCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
