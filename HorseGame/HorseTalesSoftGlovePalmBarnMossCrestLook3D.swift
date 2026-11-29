import SceneKit
import UIKit

/// Soft HT SoftGlovePalmBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlovePalmBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDWBlooms(on: root)
        addIDWStems(on: root)
        addIDWLeaves(on: root)
        addIDWBees(on: root)
        addIDWDew(on: root)
        addIDWGrass(on: root)
        addIDWButterfly(on: root)
        addIDWStone(on: root)
        addIDWSoil(on: root)
        addIDWCloth(on: root)
        addIDWBase(on: root)
        addIDWShadow(on: root)
        polishSoftGlovePalmBarnMossCrestMaterials(on: root)
    }

    private static func addIDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlovePalmBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDWStems(on root: SCNNode) {
        if root.childNode(withName: "htIDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlovePalmBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlovePalmBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDWBees(on root: SCNNode) {
        if root.childNode(withName: "htIDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlovePalmBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDWDew(on root: SCNNode) {
        if root.childNode(withName: "htIDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlovePalmBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlovePalmBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlovePalmBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDWStone(on root: SCNNode) {
        if root.childNode(withName: "htIDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlovePalmBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlovePalmBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlovePalmBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDWBase(on root: SCNNode) {
        if root.childNode(withName: "htIDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlovePalmBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlovePalmBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlovePalmBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
