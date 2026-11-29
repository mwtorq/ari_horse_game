import SceneKit
import UIKit

/// Soft HT SoftPyroxeniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPyroxeniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRwiBlooms(on: root)
        addRwiStems(on: root)
        addRwiLeaves(on: root)
        addRwiBees(on: root)
        addRwiDew(on: root)
        addRwiGrass(on: root)
        addRwiButterfly(on: root)
        addRwiStone(on: root)
        addRwiSoil(on: root)
        addRwiCloth(on: root)
        addRwiBase(on: root)
        addRwiShadow(on: root)
        polishSoftPyroxeniteMossCrestMaterials(on: root)
    }

    private static func addRwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPyroxeniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwiStems(on root: SCNNode) {
        if root.childNode(withName: "htRwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPyroxeniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPyroxeniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwiBees(on root: SCNNode) {
        if root.childNode(withName: "htRwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPyroxeniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwiDew(on root: SCNNode) {
        if root.childNode(withName: "htRwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPyroxeniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPyroxeniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPyroxeniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwiStone(on root: SCNNode) {
        if root.childNode(withName: "htRwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPyroxeniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyroxeniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyroxeniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwiBase(on root: SCNNode) {
        if root.childNode(withName: "htRwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyroxeniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPyroxeniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPyroxeniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
