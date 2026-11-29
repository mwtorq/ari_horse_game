import SceneKit
import UIKit

/// Soft HT SoftAbacusMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbacusMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBtjBlooms(on: root)
        addBtjStems(on: root)
        addBtjLeaves(on: root)
        addBtjBees(on: root)
        addBtjDew(on: root)
        addBtjGrass(on: root)
        addBtjButterfly(on: root)
        addBtjStone(on: root)
        addBtjSoil(on: root)
        addBtjCloth(on: root)
        addBtjBase(on: root)
        addBtjShadow(on: root)
        polishSoftAbacusMossCrestMaterials(on: root)
    }

    private static func addBtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbacusMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtjStems(on root: SCNNode) {
        if root.childNode(withName: "htBtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbacusMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbacusMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtjBees(on root: SCNNode) {
        if root.childNode(withName: "htBtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbacusMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtjDew(on root: SCNNode) {
        if root.childNode(withName: "htBtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbacusMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbacusMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbacusMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtjStone(on root: SCNNode) {
        if root.childNode(withName: "htBtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbacusMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAbacusMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAbacusMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtjBase(on root: SCNNode) {
        if root.childNode(withName: "htBtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAbacusMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAbacusMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbacusMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
