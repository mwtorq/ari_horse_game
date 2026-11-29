import SceneKit
import UIKit

/// Soft HT SoftSphagnumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSphagnumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqbBlooms(on: root)
        addSqbStems(on: root)
        addSqbLeaves(on: root)
        addSqbBees(on: root)
        addSqbDew(on: root)
        addSqbGrass(on: root)
        addSqbButterfly(on: root)
        addSqbStone(on: root)
        addSqbSoil(on: root)
        addSqbCloth(on: root)
        addSqbBase(on: root)
        addSqbShadow(on: root)
        polishSoftSphagnumMossCrestMaterials(on: root)
    }

    private static func addSqbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSphagnumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqbStems(on root: SCNNode) {
        if root.childNode(withName: "htSqbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSphagnumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSphagnumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqbBees(on root: SCNNode) {
        if root.childNode(withName: "htSqbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSphagnumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqbDew(on root: SCNNode) {
        if root.childNode(withName: "htSqbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSphagnumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSphagnumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSphagnumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqbStone(on root: SCNNode) {
        if root.childNode(withName: "htSqbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSphagnumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphagnumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphagnumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqbBase(on root: SCNNode) {
        if root.childNode(withName: "htSqbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphagnumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqbShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSphagnumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSphagnumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
