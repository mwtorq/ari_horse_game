import SceneKit
import UIKit

/// Soft HT MossCarpet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMossCarpetLook3D {

    static func applyAll(on root: SCNNode) {
        addMosBlooms(on: root)
        addMosStems(on: root)
        addMosLeaves(on: root)
        addMosBees(on: root)
        addMosDew(on: root)
        addMosGrass(on: root)
        addMosButterfly(on: root)
        addMosStone(on: root)
        addMosSoil(on: root)
        addMosCloth(on: root)
        addMosBase(on: root)
        addMosShadow(on: root)
        polishMossCarpetMaterials(on: root)
    }

    private static func addMosBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMosBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.mossCarpetBloom(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.05, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMosStems(on root: SCNNode) {
        if root.childNode(withName: "htMosStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.mossCarpetStem(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.025, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMosLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMosLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.mossCarpetLeaf(index: i)
            l.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.08, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMosBees(on root: SCNNode) {
        if root.childNode(withName: "htMosBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.mossCarpetBee(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.16999999999999998, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMosDew(on root: SCNNode) {
        if root.childNode(withName: "htMosDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.mossCarpetDew(index: i)
            d.position = SCNVector3(p.x + 0.35 + Float(i) * 0.08, 0.030000000000000002, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMosGrass(on root: SCNNode) {
        if root.childNode(withName: "htMosGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.mossCarpetGrass(index: i)
            g.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.1, 0.1, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMosButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMosButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.mossCarpetButterfly(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.2, 0.22999999999999998, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMosStone(on root: SCNNode) {
        if root.childNode(withName: "htMosStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.mossCarpetStone(index: i)
            s.position = SCNVector3(p.x + 0.15 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMosSoil(on root: SCNNode) {
        if root.childNode(withName: "htMosSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.mossCarpetSoil()
        s.position = SCNVector3(p.x + 0.44999999999999996, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMosCloth(on root: SCNNode) {
        if root.childNode(withName: "htMosCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.mossCarpetCloth()
        c.position = SCNVector3(p.x + 0.44999999999999996, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMosBase(on root: SCNNode) {
        if root.childNode(withName: "htMosBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.mossCarpetBase()
        b.position = SCNVector3(p.x + 0.44999999999999996, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMosShadow(on root: SCNNode) {
        if root.childNode(withName: "htMosShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMosShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.mossCarpetShadow()
        sh.position = SCNVector3(p.x + 0.44999999999999996, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMossCarpetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
