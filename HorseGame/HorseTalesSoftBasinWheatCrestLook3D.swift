import SceneKit
import UIKit

/// Soft HT SoftBasinWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasinWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBwwBlooms(on: root)
        addBwwStems(on: root)
        addBwwLeaves(on: root)
        addBwwBees(on: root)
        addBwwDew(on: root)
        addBwwGrass(on: root)
        addBwwButterfly(on: root)
        addBwwStone(on: root)
        addBwwSoil(on: root)
        addBwwCloth(on: root)
        addBwwBase(on: root)
        addBwwShadow(on: root)
        polishSoftBasinWheatCrestMaterials(on: root)
    }

    private static func addBwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasinWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwwStems(on root: SCNNode) {
        if root.childNode(withName: "htBwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasinWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasinWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwwBees(on root: SCNNode) {
        if root.childNode(withName: "htBwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasinWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwwDew(on root: SCNNode) {
        if root.childNode(withName: "htBwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasinWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasinWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasinWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwwStone(on root: SCNNode) {
        if root.childNode(withName: "htBwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasinWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasinWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasinWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwwBase(on root: SCNNode) {
        if root.childNode(withName: "htBwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasinWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBasinWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasinWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
