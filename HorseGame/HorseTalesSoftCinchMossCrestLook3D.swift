import SceneKit
import UIKit

/// Soft HT SoftCinchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYBBlooms(on: root)
        addAYBStems(on: root)
        addAYBLeaves(on: root)
        addAYBBees(on: root)
        addAYBDew(on: root)
        addAYBGrass(on: root)
        addAYBButterfly(on: root)
        addAYBStone(on: root)
        addAYBSoil(on: root)
        addAYBCloth(on: root)
        addAYBBase(on: root)
        addAYBShadow(on: root)
        polishSoftCinchMossCrestMaterials(on: root)
    }

    private static func addAYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYBStems(on root: SCNNode) {
        if root.childNode(withName: "htAYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYBBees(on root: SCNNode) {
        if root.childNode(withName: "htAYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYBDew(on root: SCNNode) {
        if root.childNode(withName: "htAYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYBStone(on root: SCNNode) {
        if root.childNode(withName: "htAYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCinchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCinchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYBBase(on root: SCNNode) {
        if root.childNode(withName: "htAYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCinchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCinchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
