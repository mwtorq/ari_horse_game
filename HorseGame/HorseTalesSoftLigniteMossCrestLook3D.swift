import SceneKit
import UIKit

/// Soft HT SoftLigniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLigniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWguBlooms(on: root)
        addWguStems(on: root)
        addWguLeaves(on: root)
        addWguBees(on: root)
        addWguDew(on: root)
        addWguGrass(on: root)
        addWguButterfly(on: root)
        addWguStone(on: root)
        addWguSoil(on: root)
        addWguCloth(on: root)
        addWguBase(on: root)
        addWguShadow(on: root)
        polishSoftLigniteMossCrestMaterials(on: root)
    }

    private static func addWguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLigniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWguStems(on root: SCNNode) {
        if root.childNode(withName: "htWguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLigniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLigniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWguBees(on root: SCNNode) {
        if root.childNode(withName: "htWguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLigniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWguDew(on root: SCNNode) {
        if root.childNode(withName: "htWguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLigniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWguGrass(on root: SCNNode) {
        if root.childNode(withName: "htWguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLigniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLigniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWguStone(on root: SCNNode) {
        if root.childNode(withName: "htWguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLigniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWguSoil(on root: SCNNode) {
        if root.childNode(withName: "htWguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLigniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWguCloth(on root: SCNNode) {
        if root.childNode(withName: "htWguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLigniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWguBase(on root: SCNNode) {
        if root.childNode(withName: "htWguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLigniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWguShadow(on root: SCNNode) {
        if root.childNode(withName: "htWguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWguShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLigniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLigniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
