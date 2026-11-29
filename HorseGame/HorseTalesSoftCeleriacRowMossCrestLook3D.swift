import SceneKit
import UIKit

/// Soft HT SoftCeleriacRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCeleriacRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJBBlooms(on: root)
        addAJBStems(on: root)
        addAJBLeaves(on: root)
        addAJBBees(on: root)
        addAJBDew(on: root)
        addAJBGrass(on: root)
        addAJBButterfly(on: root)
        addAJBStone(on: root)
        addAJBSoil(on: root)
        addAJBCloth(on: root)
        addAJBBase(on: root)
        addAJBShadow(on: root)
        polishSoftCeleriacRowMossCrestMaterials(on: root)
    }

    private static func addAJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCeleriacRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJBStems(on root: SCNNode) {
        if root.childNode(withName: "htAJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCeleriacRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCeleriacRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJBBees(on root: SCNNode) {
        if root.childNode(withName: "htAJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCeleriacRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJBDew(on root: SCNNode) {
        if root.childNode(withName: "htAJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCeleriacRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCeleriacRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCeleriacRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJBStone(on root: SCNNode) {
        if root.childNode(withName: "htAJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCeleriacRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCeleriacRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCeleriacRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJBBase(on root: SCNNode) {
        if root.childNode(withName: "htAJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCeleriacRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCeleriacRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCeleriacRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
