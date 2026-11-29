import SceneKit
import UIKit

/// Soft HT SoftCasseroleDishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCasseroleDishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXHBlooms(on: root)
        addDXHStems(on: root)
        addDXHLeaves(on: root)
        addDXHBees(on: root)
        addDXHDew(on: root)
        addDXHGrass(on: root)
        addDXHButterfly(on: root)
        addDXHStone(on: root)
        addDXHSoil(on: root)
        addDXHCloth(on: root)
        addDXHBase(on: root)
        addDXHShadow(on: root)
        polishSoftCasseroleDishMossCrestMaterials(on: root)
    }

    private static func addDXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCasseroleDishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXHStems(on root: SCNNode) {
        if root.childNode(withName: "htDXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCasseroleDishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCasseroleDishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXHBees(on root: SCNNode) {
        if root.childNode(withName: "htDXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCasseroleDishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXHDew(on root: SCNNode) {
        if root.childNode(withName: "htDXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCasseroleDishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCasseroleDishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCasseroleDishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXHStone(on root: SCNNode) {
        if root.childNode(withName: "htDXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCasseroleDishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCasseroleDishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCasseroleDishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXHBase(on root: SCNNode) {
        if root.childNode(withName: "htDXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCasseroleDishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCasseroleDishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCasseroleDishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
