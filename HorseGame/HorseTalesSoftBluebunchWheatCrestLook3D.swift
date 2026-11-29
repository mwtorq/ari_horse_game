import SceneKit
import UIKit

/// Soft HT SoftBluebunchWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluebunchWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbwBlooms(on: root)
        addBbwStems(on: root)
        addBbwLeaves(on: root)
        addBbwBees(on: root)
        addBbwDew(on: root)
        addBbwGrass(on: root)
        addBbwButterfly(on: root)
        addBbwStone(on: root)
        addBbwSoil(on: root)
        addBbwCloth(on: root)
        addBbwBase(on: root)
        addBbwShadow(on: root)
        polishSoftBluebunchWheatCrestMaterials(on: root)
    }

    private static func addBbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluebunchWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbwStems(on root: SCNNode) {
        if root.childNode(withName: "htBbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluebunchWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluebunchWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbwBees(on root: SCNNode) {
        if root.childNode(withName: "htBbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluebunchWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbwDew(on root: SCNNode) {
        if root.childNode(withName: "htBbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluebunchWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluebunchWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluebunchWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbwStone(on root: SCNNode) {
        if root.childNode(withName: "htBbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluebunchWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBluebunchWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBluebunchWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbwBase(on root: SCNNode) {
        if root.childNode(withName: "htBbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBluebunchWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBluebunchWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluebunchWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
