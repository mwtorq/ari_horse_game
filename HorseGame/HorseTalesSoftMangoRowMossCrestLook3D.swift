import SceneKit
import UIKit

/// Soft HT SoftMangoRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMangoRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMOBlooms(on: root)
        addAMOStems(on: root)
        addAMOLeaves(on: root)
        addAMOBees(on: root)
        addAMODew(on: root)
        addAMOGrass(on: root)
        addAMOButterfly(on: root)
        addAMOStone(on: root)
        addAMOSoil(on: root)
        addAMOCloth(on: root)
        addAMOBase(on: root)
        addAMOShadow(on: root)
        polishSoftMangoRowMossCrestMaterials(on: root)
    }

    private static func addAMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMangoRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMOStems(on root: SCNNode) {
        if root.childNode(withName: "htAMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMangoRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMangoRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMOBees(on root: SCNNode) {
        if root.childNode(withName: "htAMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMangoRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMODew(on root: SCNNode) {
        if root.childNode(withName: "htAMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMangoRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMangoRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMangoRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMOStone(on root: SCNNode) {
        if root.childNode(withName: "htAMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMangoRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMangoRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMangoRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMOBase(on root: SCNNode) {
        if root.childNode(withName: "htAMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMangoRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMangoRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMangoRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
