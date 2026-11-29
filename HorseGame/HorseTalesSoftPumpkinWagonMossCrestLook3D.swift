import SceneKit
import UIKit

/// Soft HT SoftPumpkinWagonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinWagonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addItjBlooms(on: root)
        addItjStems(on: root)
        addItjLeaves(on: root)
        addItjBees(on: root)
        addItjDew(on: root)
        addItjGrass(on: root)
        addItjButterfly(on: root)
        addItjStone(on: root)
        addItjSoil(on: root)
        addItjCloth(on: root)
        addItjBase(on: root)
        addItjShadow(on: root)
        polishSoftPumpkinWagonMossCrestMaterials(on: root)
    }

    private static func addItjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htItjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinWagonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItjStems(on root: SCNNode) {
        if root.childNode(withName: "htItjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinWagonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htItjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinWagonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addItjBees(on root: SCNNode) {
        if root.childNode(withName: "htItjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinWagonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItjDew(on root: SCNNode) {
        if root.childNode(withName: "htItjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinWagonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addItjGrass(on root: SCNNode) {
        if root.childNode(withName: "htItjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinWagonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addItjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htItjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinWagonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItjStone(on root: SCNNode) {
        if root.childNode(withName: "htItjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinWagonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItjSoil(on root: SCNNode) {
        if root.childNode(withName: "htItjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPumpkinWagonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItjCloth(on root: SCNNode) {
        if root.childNode(withName: "htItjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPumpkinWagonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItjBase(on root: SCNNode) {
        if root.childNode(withName: "htItjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPumpkinWagonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItjShadow(on root: SCNNode) {
        if root.childNode(withName: "htItjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPumpkinWagonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinWagonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
