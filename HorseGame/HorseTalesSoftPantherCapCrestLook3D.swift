import SceneKit
import UIKit

/// Soft HT SoftPantherCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPantherCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTopBlooms(on: root)
        addTopStems(on: root)
        addTopLeaves(on: root)
        addTopBees(on: root)
        addTopDew(on: root)
        addTopGrass(on: root)
        addTopButterfly(on: root)
        addTopStone(on: root)
        addTopSoil(on: root)
        addTopCloth(on: root)
        addTopBase(on: root)
        addTopShadow(on: root)
        polishSoftPantherCapCrestMaterials(on: root)
    }

    private static func addTopBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTopBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPantherCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTopStems(on root: SCNNode) {
        if root.childNode(withName: "htTopStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPantherCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTopLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTopLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPantherCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTopBees(on root: SCNNode) {
        if root.childNode(withName: "htTopBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPantherCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTopDew(on root: SCNNode) {
        if root.childNode(withName: "htTopDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPantherCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTopGrass(on root: SCNNode) {
        if root.childNode(withName: "htTopGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPantherCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTopButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTopButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPantherCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTopStone(on root: SCNNode) {
        if root.childNode(withName: "htTopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPantherCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTopSoil(on root: SCNNode) {
        if root.childNode(withName: "htTopSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPantherCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTopCloth(on root: SCNNode) {
        if root.childNode(withName: "htTopCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPantherCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTopBase(on root: SCNNode) {
        if root.childNode(withName: "htTopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPantherCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTopShadow(on root: SCNNode) {
        if root.childNode(withName: "htTopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTopShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPantherCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPantherCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
