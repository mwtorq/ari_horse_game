import SceneKit
import UIKit

/// Soft HT SoftAfterglowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAfterglowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGoyBlooms(on: root)
        addGoyStems(on: root)
        addGoyLeaves(on: root)
        addGoyBees(on: root)
        addGoyDew(on: root)
        addGoyGrass(on: root)
        addGoyButterfly(on: root)
        addGoyStone(on: root)
        addGoySoil(on: root)
        addGoyCloth(on: root)
        addGoyBase(on: root)
        addGoyShadow(on: root)
        polishSoftAfterglowMossCrestMaterials(on: root)
    }

    private static func addGoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAfterglowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGoyStems(on root: SCNNode) {
        if root.childNode(withName: "htGoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAfterglowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAfterglowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGoyBees(on root: SCNNode) {
        if root.childNode(withName: "htGoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAfterglowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGoyDew(on root: SCNNode) {
        if root.childNode(withName: "htGoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAfterglowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htGoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAfterglowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAfterglowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGoyStone(on root: SCNNode) {
        if root.childNode(withName: "htGoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAfterglowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGoySoil(on root: SCNNode) {
        if root.childNode(withName: "htGoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAfterglowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htGoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAfterglowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGoyBase(on root: SCNNode) {
        if root.childNode(withName: "htGoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAfterglowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htGoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGoyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAfterglowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAfterglowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
