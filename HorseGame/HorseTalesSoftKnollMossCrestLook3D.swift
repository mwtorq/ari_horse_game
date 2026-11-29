import SceneKit
import UIKit

/// Soft HT SoftKnollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKnoBlooms(on: root)
        addKnoStems(on: root)
        addKnoLeaves(on: root)
        addKnoBees(on: root)
        addKnoDew(on: root)
        addKnoGrass(on: root)
        addKnoButterfly(on: root)
        addKnoStone(on: root)
        addKnoSoil(on: root)
        addKnoCloth(on: root)
        addKnoBase(on: root)
        addKnoShadow(on: root)
        polishSoftKnollMossCrestMaterials(on: root)
    }

    private static func addKnoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKnoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnoStems(on root: SCNNode) {
        if root.childNode(withName: "htKnoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKnoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKnoBees(on root: SCNNode) {
        if root.childNode(withName: "htKnoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnoDew(on root: SCNNode) {
        if root.childNode(withName: "htKnoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKnoGrass(on root: SCNNode) {
        if root.childNode(withName: "htKnoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKnoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKnoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnoStone(on root: SCNNode) {
        if root.childNode(withName: "htKnoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnoSoil(on root: SCNNode) {
        if root.childNode(withName: "htKnoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnoCloth(on root: SCNNode) {
        if root.childNode(withName: "htKnoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnoBase(on root: SCNNode) {
        if root.childNode(withName: "htKnoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnoShadow(on root: SCNNode) {
        if root.childNode(withName: "htKnoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
