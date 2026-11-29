import SceneKit
import UIKit

/// Soft HT SoftPersimmonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPersimmonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPoyBlooms(on: root)
        addPoyStems(on: root)
        addPoyLeaves(on: root)
        addPoyBees(on: root)
        addPoyDew(on: root)
        addPoyGrass(on: root)
        addPoyButterfly(on: root)
        addPoyStone(on: root)
        addPoySoil(on: root)
        addPoyCloth(on: root)
        addPoyBase(on: root)
        addPoyShadow(on: root)
        polishSoftPersimmonMossCrestMaterials(on: root)
    }

    private static func addPoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPersimmonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoyStems(on root: SCNNode) {
        if root.childNode(withName: "htPoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPersimmonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPersimmonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPoyBees(on root: SCNNode) {
        if root.childNode(withName: "htPoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPersimmonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoyDew(on root: SCNNode) {
        if root.childNode(withName: "htPoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPersimmonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htPoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPersimmonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPersimmonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoyStone(on root: SCNNode) {
        if root.childNode(withName: "htPoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPersimmonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPoySoil(on root: SCNNode) {
        if root.childNode(withName: "htPoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPersimmonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htPoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPersimmonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPoyBase(on root: SCNNode) {
        if root.childNode(withName: "htPoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPersimmonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htPoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPersimmonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPersimmonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
