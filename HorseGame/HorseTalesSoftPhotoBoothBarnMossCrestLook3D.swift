import SceneKit
import UIKit

/// Soft HT SoftPhotoBoothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhotoBoothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJHBlooms(on: root)
        addGJHStems(on: root)
        addGJHLeaves(on: root)
        addGJHBees(on: root)
        addGJHDew(on: root)
        addGJHGrass(on: root)
        addGJHButterfly(on: root)
        addGJHStone(on: root)
        addGJHSoil(on: root)
        addGJHCloth(on: root)
        addGJHBase(on: root)
        addGJHShadow(on: root)
        polishSoftPhotoBoothBarnMossCrestMaterials(on: root)
    }

    private static func addGJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhotoBoothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJHStems(on root: SCNNode) {
        if root.childNode(withName: "htGJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhotoBoothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhotoBoothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJHBees(on root: SCNNode) {
        if root.childNode(withName: "htGJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhotoBoothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJHDew(on root: SCNNode) {
        if root.childNode(withName: "htGJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhotoBoothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhotoBoothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhotoBoothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJHStone(on root: SCNNode) {
        if root.childNode(withName: "htGJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhotoBoothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhotoBoothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhotoBoothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJHBase(on root: SCNNode) {
        if root.childNode(withName: "htGJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhotoBoothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhotoBoothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhotoBoothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
