import SceneKit
import UIKit

/// Soft HT SoftWindowRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindowRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQufBlooms(on: root)
        addQufStems(on: root)
        addQufLeaves(on: root)
        addQufBees(on: root)
        addQufDew(on: root)
        addQufGrass(on: root)
        addQufButterfly(on: root)
        addQufStone(on: root)
        addQufSoil(on: root)
        addQufCloth(on: root)
        addQufBase(on: root)
        addQufShadow(on: root)
        polishSoftWindowRockMossCrestMaterials(on: root)
    }

    private static func addQufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindowRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQufStems(on root: SCNNode) {
        if root.childNode(withName: "htQufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindowRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindowRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQufBees(on root: SCNNode) {
        if root.childNode(withName: "htQufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindowRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQufDew(on root: SCNNode) {
        if root.childNode(withName: "htQufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindowRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQufGrass(on root: SCNNode) {
        if root.childNode(withName: "htQufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindowRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindowRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQufStone(on root: SCNNode) {
        if root.childNode(withName: "htQufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindowRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQufSoil(on root: SCNNode) {
        if root.childNode(withName: "htQufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQufCloth(on root: SCNNode) {
        if root.childNode(withName: "htQufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQufBase(on root: SCNNode) {
        if root.childNode(withName: "htQufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQufShadow(on root: SCNNode) {
        if root.childNode(withName: "htQufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQufShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindowRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
