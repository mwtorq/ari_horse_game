import SceneKit
import UIKit

/// Soft HT SoftMasonBeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasonBeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBhwBlooms(on: root)
        addBhwStems(on: root)
        addBhwLeaves(on: root)
        addBhwBees(on: root)
        addBhwDew(on: root)
        addBhwGrass(on: root)
        addBhwButterfly(on: root)
        addBhwStone(on: root)
        addBhwSoil(on: root)
        addBhwCloth(on: root)
        addBhwBase(on: root)
        addBhwShadow(on: root)
        polishSoftMasonBeeMossCrestMaterials(on: root)
    }

    private static func addBhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasonBeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhwStems(on root: SCNNode) {
        if root.childNode(withName: "htBhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasonBeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasonBeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBhwBees(on root: SCNNode) {
        if root.childNode(withName: "htBhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasonBeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhwDew(on root: SCNNode) {
        if root.childNode(withName: "htBhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasonBeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasonBeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasonBeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhwStone(on root: SCNNode) {
        if root.childNode(withName: "htBhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasonBeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhwBase(on root: SCNNode) {
        if root.childNode(withName: "htBhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonBeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasonBeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
