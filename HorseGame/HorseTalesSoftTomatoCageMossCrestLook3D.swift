import SceneKit
import UIKit

/// Soft HT SoftTomatoCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTomatoCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOwjBlooms(on: root)
        addOwjStems(on: root)
        addOwjLeaves(on: root)
        addOwjBees(on: root)
        addOwjDew(on: root)
        addOwjGrass(on: root)
        addOwjButterfly(on: root)
        addOwjStone(on: root)
        addOwjSoil(on: root)
        addOwjCloth(on: root)
        addOwjBase(on: root)
        addOwjShadow(on: root)
        polishSoftTomatoCageMossCrestMaterials(on: root)
    }

    private static func addOwjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOwjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTomatoCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwjStems(on root: SCNNode) {
        if root.childNode(withName: "htOwjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTomatoCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOwjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTomatoCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOwjBees(on root: SCNNode) {
        if root.childNode(withName: "htOwjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTomatoCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwjDew(on root: SCNNode) {
        if root.childNode(withName: "htOwjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTomatoCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOwjGrass(on root: SCNNode) {
        if root.childNode(withName: "htOwjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTomatoCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOwjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOwjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTomatoCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwjStone(on root: SCNNode) {
        if root.childNode(withName: "htOwjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTomatoCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwjSoil(on root: SCNNode) {
        if root.childNode(withName: "htOwjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTomatoCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwjCloth(on root: SCNNode) {
        if root.childNode(withName: "htOwjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTomatoCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwjBase(on root: SCNNode) {
        if root.childNode(withName: "htOwjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTomatoCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwjShadow(on root: SCNNode) {
        if root.childNode(withName: "htOwjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTomatoCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTomatoCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
