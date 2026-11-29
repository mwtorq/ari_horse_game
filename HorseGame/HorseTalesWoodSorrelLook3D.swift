import SceneKit
import UIKit

/// Soft HT WoodSorrel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWoodSorrelLook3D {

    static func applyAll(on root: SCNNode) {
        addWsrBlooms(on: root)
        addWsrStems(on: root)
        addWsrLeaves(on: root)
        addWsrBees(on: root)
        addWsrDew(on: root)
        addWsrGrass(on: root)
        addWsrButterfly(on: root)
        addWsrStone(on: root)
        addWsrSoil(on: root)
        addWsrCloth(on: root)
        addWsrBase(on: root)
        addWsrShadow(on: root)
        polishWoodSorrelMaterials(on: root)
    }

    private static func addWsrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.woodSorrelBloom(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i % 4) * 0.12, 0.08, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsrStems(on root: SCNNode) {
        if root.childNode(withName: "htWsrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.woodSorrelStem(index: i)
            st.position = SCNVector3(p.x + -0.45 + Float(i % 4) * 0.12, 0.04, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.woodSorrelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.11, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsrBees(on root: SCNNode) {
        if root.childNode(withName: "htWsrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.woodSorrelBee(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.15, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsrDew(on root: SCNNode) {
        if root.childNode(withName: "htWsrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.woodSorrelDew(index: i)
            d.position = SCNVector3(p.x + -0.4 + Float(i) * 0.08, 0.05, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsrGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.woodSorrelGrass(index: i)
            g.position = SCNVector3(p.x + -0.55 + Float(i) * 0.1, 0.1, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.woodSorrelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i) * 0.2, 0.21, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsrStone(on root: SCNNode) {
        if root.childNode(withName: "htWsrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.woodSorrelStone(index: i)
            st.position = SCNVector3(p.x + -0.6 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsrSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.woodSorrelSoil()
        so.position = SCNVector3(p.x + -0.3, 0.03, p.z + -0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWsrCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.woodSorrelCloth()
        c.position = SCNVector3(p.x + -0.3, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWsrBase(on root: SCNNode) {
        if root.childNode(withName: "htWsrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.woodSorrelBase()
        b.position = SCNVector3(p.x + -0.3, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWsrShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsrShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.woodSorrelShadow()
        sh.position = SCNVector3(p.x + -0.3, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWoodSorrelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
