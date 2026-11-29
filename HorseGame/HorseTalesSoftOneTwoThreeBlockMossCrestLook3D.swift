import SceneKit
import UIKit

/// Soft HT SoftOneTwoThreeBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOneTwoThreeBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGBBlooms(on: root)
        addEGBStems(on: root)
        addEGBLeaves(on: root)
        addEGBBees(on: root)
        addEGBDew(on: root)
        addEGBGrass(on: root)
        addEGBButterfly(on: root)
        addEGBStone(on: root)
        addEGBSoil(on: root)
        addEGBCloth(on: root)
        addEGBBase(on: root)
        addEGBShadow(on: root)
        polishSoftOneTwoThreeBlockMossCrestMaterials(on: root)
    }

    private static func addEGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softOneTwoThreeBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGBStems(on root: SCNNode) {
        if root.childNode(withName: "htEGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softOneTwoThreeBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softOneTwoThreeBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGBBees(on root: SCNNode) {
        if root.childNode(withName: "htEGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softOneTwoThreeBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGBDew(on root: SCNNode) {
        if root.childNode(withName: "htEGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softOneTwoThreeBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softOneTwoThreeBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softOneTwoThreeBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGBStone(on root: SCNNode) {
        if root.childNode(withName: "htEGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softOneTwoThreeBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOneTwoThreeBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOneTwoThreeBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGBBase(on root: SCNNode) {
        if root.childNode(withName: "htEGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOneTwoThreeBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softOneTwoThreeBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOneTwoThreeBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
