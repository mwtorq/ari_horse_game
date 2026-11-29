import SceneKit
import UIKit

/// Soft HT BeaverLodge accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeaverLodgeLook3D {

    static func applyAll(on root: SCNNode) {
        addBvlBlooms(on: root)
        addBvlStems(on: root)
        addBvlLeaves(on: root)
        addBvlBees(on: root)
        addBvlDew(on: root)
        addBvlGrass(on: root)
        addBvlButterfly(on: root)
        addBvlStone(on: root)
        addBvlSoil(on: root)
        addBvlCloth(on: root)
        addBvlBase(on: root)
        addBvlShadow(on: root)
        polishBeaverLodgeMaterials(on: root)
    }

    private static func addBvlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBvlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.beaverLodgeBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.12, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBvlStems(on root: SCNNode) {
        if root.childNode(withName: "htBvlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.beaverLodgeStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.06, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBvlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBvlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.beaverLodgeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.15, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBvlBees(on root: SCNNode) {
        if root.childNode(withName: "htBvlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.beaverLodgeBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.22, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBvlDew(on root: SCNNode) {
        if root.childNode(withName: "htBvlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.beaverLodgeDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.08, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBvlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBvlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.beaverLodgeGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.13999999999999999, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBvlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBvlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.beaverLodgeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.28, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBvlStone(on root: SCNNode) {
        if root.childNode(withName: "htBvlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.beaverLodgeStone(index: i)
            st.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBvlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBvlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.beaverLodgeSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBvlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBvlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.beaverLodgeCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBvlBase(on root: SCNNode) {
        if root.childNode(withName: "htBvlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.beaverLodgeBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBvlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBvlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBvlShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.beaverLodgeShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBeaverLodgeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
