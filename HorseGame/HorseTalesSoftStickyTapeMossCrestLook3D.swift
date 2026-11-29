import SceneKit
import UIKit

/// Soft HT SoftStickyTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickyTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGBBlooms(on: root)
        addBGBStems(on: root)
        addBGBLeaves(on: root)
        addBGBBees(on: root)
        addBGBDew(on: root)
        addBGBGrass(on: root)
        addBGBButterfly(on: root)
        addBGBStone(on: root)
        addBGBSoil(on: root)
        addBGBCloth(on: root)
        addBGBBase(on: root)
        addBGBShadow(on: root)
        polishSoftStickyTapeMossCrestMaterials(on: root)
    }

    private static func addBGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickyTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGBStems(on root: SCNNode) {
        if root.childNode(withName: "htBGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickyTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickyTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGBBees(on root: SCNNode) {
        if root.childNode(withName: "htBGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickyTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGBDew(on root: SCNNode) {
        if root.childNode(withName: "htBGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickyTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickyTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickyTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGBStone(on root: SCNNode) {
        if root.childNode(withName: "htBGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickyTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickyTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickyTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGBBase(on root: SCNNode) {
        if root.childNode(withName: "htBGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickyTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStickyTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickyTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
