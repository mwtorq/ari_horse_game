import SceneKit
import UIKit

/// Soft HT SoftGalleryRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGalleryRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEABBlooms(on: root)
        addEABStems(on: root)
        addEABLeaves(on: root)
        addEABBees(on: root)
        addEABDew(on: root)
        addEABGrass(on: root)
        addEABButterfly(on: root)
        addEABStone(on: root)
        addEABSoil(on: root)
        addEABCloth(on: root)
        addEABBase(on: root)
        addEABShadow(on: root)
        polishSoftGalleryRailMossCrestMaterials(on: root)
    }

    private static func addEABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGalleryRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEABStems(on root: SCNNode) {
        if root.childNode(withName: "htEABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGalleryRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGalleryRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEABBees(on root: SCNNode) {
        if root.childNode(withName: "htEABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGalleryRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEABDew(on root: SCNNode) {
        if root.childNode(withName: "htEABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGalleryRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEABGrass(on root: SCNNode) {
        if root.childNode(withName: "htEABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGalleryRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGalleryRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEABStone(on root: SCNNode) {
        if root.childNode(withName: "htEABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGalleryRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEABSoil(on root: SCNNode) {
        if root.childNode(withName: "htEABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGalleryRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEABCloth(on root: SCNNode) {
        if root.childNode(withName: "htEABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGalleryRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEABBase(on root: SCNNode) {
        if root.childNode(withName: "htEABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGalleryRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEABShadow(on root: SCNNode) {
        if root.childNode(withName: "htEABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEABShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGalleryRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGalleryRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
