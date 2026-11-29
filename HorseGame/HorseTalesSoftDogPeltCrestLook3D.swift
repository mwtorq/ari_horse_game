import SceneKit
import UIKit

/// Soft HT SoftDogPeltCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogPeltCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDopBlooms(on: root)
        addDopStems(on: root)
        addDopLeaves(on: root)
        addDopBees(on: root)
        addDopDew(on: root)
        addDopGrass(on: root)
        addDopButterfly(on: root)
        addDopStone(on: root)
        addDopSoil(on: root)
        addDopCloth(on: root)
        addDopBase(on: root)
        addDopShadow(on: root)
        polishSoftDogPeltCrestMaterials(on: root)
    }

    private static func addDopBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDopBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogPeltCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDopStems(on root: SCNNode) {
        if root.childNode(withName: "htDopStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogPeltCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDopLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDopLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogPeltCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDopBees(on root: SCNNode) {
        if root.childNode(withName: "htDopBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogPeltCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDopDew(on root: SCNNode) {
        if root.childNode(withName: "htDopDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogPeltCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDopGrass(on root: SCNNode) {
        if root.childNode(withName: "htDopGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogPeltCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDopButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDopButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogPeltCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDopStone(on root: SCNNode) {
        if root.childNode(withName: "htDopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogPeltCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDopSoil(on root: SCNNode) {
        if root.childNode(withName: "htDopSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogPeltCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDopCloth(on root: SCNNode) {
        if root.childNode(withName: "htDopCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogPeltCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDopBase(on root: SCNNode) {
        if root.childNode(withName: "htDopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogPeltCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDopShadow(on root: SCNNode) {
        if root.childNode(withName: "htDopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDopShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogPeltCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogPeltCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
