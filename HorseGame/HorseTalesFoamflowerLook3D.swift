import SceneKit
import UIKit

/// Soft HT Foamflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFoamflowerLook3D {

    static func applyAll(on root: SCNNode) {
        addFmfBlooms(on: root)
        addFmfStems(on: root)
        addFmfLeaves(on: root)
        addFmfBees(on: root)
        addFmfDew(on: root)
        addFmfGrass(on: root)
        addFmfButterfly(on: root)
        addFmfStone(on: root)
        addFmfSoil(on: root)
        addFmfCloth(on: root)
        addFmfBase(on: root)
        addFmfShadow(on: root)
        polishFoamflowerMaterials(on: root)
    }

    private static func addFmfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.foamflowerBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.1, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmfStems(on root: SCNNode) {
        if root.childNode(withName: "htFmfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.foamflowerStem(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.05, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.foamflowerLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35 + Float(i) * 0.12, 0.13, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmfBees(on root: SCNNode) {
        if root.childNode(withName: "htFmfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.foamflowerBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.18, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmfDew(on root: SCNNode) {
        if root.childNode(withName: "htFmfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.foamflowerDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.06, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmfGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.foamflowerGrass(index: i)
            g.position = SCNVector3(p.x + 0.3 + Float(i) * 0.1, 0.12, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.foamflowerButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.24, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmfStone(on root: SCNNode) {
        if root.childNode(withName: "htFmfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.foamflowerStone(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmfSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.foamflowerSoil()
        so.position = SCNVector3(p.x + 0.55, 0.03, p.z + 0.55)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFmfCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.foamflowerCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFmfBase(on root: SCNNode) {
        if root.childNode(withName: "htFmfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.foamflowerBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFmfShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmfShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.foamflowerShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFoamflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
