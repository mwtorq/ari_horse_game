import SceneKit
import UIKit

/// Soft HT SoftScreenDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScreenDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKajBlooms(on: root)
        addKajStems(on: root)
        addKajLeaves(on: root)
        addKajBees(on: root)
        addKajDew(on: root)
        addKajGrass(on: root)
        addKajButterfly(on: root)
        addKajStone(on: root)
        addKajSoil(on: root)
        addKajCloth(on: root)
        addKajBase(on: root)
        addKajShadow(on: root)
        polishSoftScreenDoorMossCrestMaterials(on: root)
    }

    private static func addKajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScreenDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKajStems(on root: SCNNode) {
        if root.childNode(withName: "htKajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScreenDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScreenDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKajBees(on root: SCNNode) {
        if root.childNode(withName: "htKajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScreenDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKajDew(on root: SCNNode) {
        if root.childNode(withName: "htKajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScreenDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKajGrass(on root: SCNNode) {
        if root.childNode(withName: "htKajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScreenDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScreenDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKajStone(on root: SCNNode) {
        if root.childNode(withName: "htKajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScreenDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKajSoil(on root: SCNNode) {
        if root.childNode(withName: "htKajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKajCloth(on root: SCNNode) {
        if root.childNode(withName: "htKajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKajBase(on root: SCNNode) {
        if root.childNode(withName: "htKajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKajShadow(on root: SCNNode) {
        if root.childNode(withName: "htKajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKajShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScreenDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
