import SceneKit
import UIKit

/// Soft HT SoftCookieJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCookieJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUHBlooms(on: root)
        addDUHStems(on: root)
        addDUHLeaves(on: root)
        addDUHBees(on: root)
        addDUHDew(on: root)
        addDUHGrass(on: root)
        addDUHButterfly(on: root)
        addDUHStone(on: root)
        addDUHSoil(on: root)
        addDUHCloth(on: root)
        addDUHBase(on: root)
        addDUHShadow(on: root)
        polishSoftCookieJarMossCrestMaterials(on: root)
    }

    private static func addDUHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCookieJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUHStems(on root: SCNNode) {
        if root.childNode(withName: "htDUHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCookieJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCookieJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUHBees(on root: SCNNode) {
        if root.childNode(withName: "htDUHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCookieJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUHDew(on root: SCNNode) {
        if root.childNode(withName: "htDUHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCookieJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCookieJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCookieJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUHStone(on root: SCNNode) {
        if root.childNode(withName: "htDUHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCookieJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCookieJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCookieJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUHBase(on root: SCNNode) {
        if root.childNode(withName: "htDUHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCookieJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCookieJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCookieJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
