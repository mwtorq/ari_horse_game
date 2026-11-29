import SceneKit
import UIKit

/// Soft HT SoftHeadlandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeadlandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEcjBlooms(on: root)
        addEcjStems(on: root)
        addEcjLeaves(on: root)
        addEcjBees(on: root)
        addEcjDew(on: root)
        addEcjGrass(on: root)
        addEcjButterfly(on: root)
        addEcjStone(on: root)
        addEcjSoil(on: root)
        addEcjCloth(on: root)
        addEcjBase(on: root)
        addEcjShadow(on: root)
        polishSoftHeadlandMossCrestMaterials(on: root)
    }

    private static func addEcjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEcjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeadlandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcjStems(on root: SCNNode) {
        if root.childNode(withName: "htEcjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeadlandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEcjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeadlandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEcjBees(on root: SCNNode) {
        if root.childNode(withName: "htEcjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeadlandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcjDew(on root: SCNNode) {
        if root.childNode(withName: "htEcjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeadlandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEcjGrass(on root: SCNNode) {
        if root.childNode(withName: "htEcjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeadlandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEcjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEcjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeadlandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcjStone(on root: SCNNode) {
        if root.childNode(withName: "htEcjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeadlandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcjSoil(on root: SCNNode) {
        if root.childNode(withName: "htEcjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcjCloth(on root: SCNNode) {
        if root.childNode(withName: "htEcjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcjBase(on root: SCNNode) {
        if root.childNode(withName: "htEcjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcjShadow(on root: SCNNode) {
        if root.childNode(withName: "htEcjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHeadlandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeadlandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
