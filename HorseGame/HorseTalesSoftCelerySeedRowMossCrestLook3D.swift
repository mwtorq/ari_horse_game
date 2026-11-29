import SceneKit
import UIKit

/// Soft HT SoftCelerySeedRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCelerySeedRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGCBlooms(on: root)
        addAGCStems(on: root)
        addAGCLeaves(on: root)
        addAGCBees(on: root)
        addAGCDew(on: root)
        addAGCGrass(on: root)
        addAGCButterfly(on: root)
        addAGCStone(on: root)
        addAGCSoil(on: root)
        addAGCCloth(on: root)
        addAGCBase(on: root)
        addAGCShadow(on: root)
        polishSoftCelerySeedRowMossCrestMaterials(on: root)
    }

    private static func addAGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCelerySeedRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGCStems(on root: SCNNode) {
        if root.childNode(withName: "htAGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCelerySeedRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCelerySeedRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGCBees(on root: SCNNode) {
        if root.childNode(withName: "htAGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCelerySeedRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGCDew(on root: SCNNode) {
        if root.childNode(withName: "htAGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCelerySeedRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCelerySeedRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCelerySeedRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGCStone(on root: SCNNode) {
        if root.childNode(withName: "htAGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCelerySeedRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCelerySeedRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCelerySeedRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGCBase(on root: SCNNode) {
        if root.childNode(withName: "htAGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCelerySeedRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCelerySeedRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCelerySeedRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
