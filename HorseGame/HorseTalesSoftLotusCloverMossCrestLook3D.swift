import SceneKit
import UIKit

/// Soft HT SoftLotusCloverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLotusCloverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAPBlooms(on: root)
        addAAPStems(on: root)
        addAAPLeaves(on: root)
        addAAPBees(on: root)
        addAAPDew(on: root)
        addAAPGrass(on: root)
        addAAPButterfly(on: root)
        addAAPStone(on: root)
        addAAPSoil(on: root)
        addAAPCloth(on: root)
        addAAPBase(on: root)
        addAAPShadow(on: root)
        polishSoftLotusCloverMossCrestMaterials(on: root)
    }

    private static func addAAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLotusCloverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAPStems(on root: SCNNode) {
        if root.childNode(withName: "htAAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLotusCloverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLotusCloverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAPBees(on root: SCNNode) {
        if root.childNode(withName: "htAAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLotusCloverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAPDew(on root: SCNNode) {
        if root.childNode(withName: "htAAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLotusCloverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLotusCloverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLotusCloverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAPStone(on root: SCNNode) {
        if root.childNode(withName: "htAAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLotusCloverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLotusCloverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLotusCloverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAPBase(on root: SCNNode) {
        if root.childNode(withName: "htAAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLotusCloverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLotusCloverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLotusCloverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
