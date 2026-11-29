import SceneKit
import UIKit

/// Soft HT SoftLidClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKABBlooms(on: root)
        addKABStems(on: root)
        addKABLeaves(on: root)
        addKABBees(on: root)
        addKABDew(on: root)
        addKABGrass(on: root)
        addKABButterfly(on: root)
        addKABStone(on: root)
        addKABSoil(on: root)
        addKABCloth(on: root)
        addKABBase(on: root)
        addKABShadow(on: root)
        polishSoftLidClothMossCrestMaterials(on: root)
    }

    private static func addKABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKABStems(on root: SCNNode) {
        if root.childNode(withName: "htKABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKABBees(on root: SCNNode) {
        if root.childNode(withName: "htKABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKABDew(on root: SCNNode) {
        if root.childNode(withName: "htKABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKABGrass(on root: SCNNode) {
        if root.childNode(withName: "htKABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKABStone(on root: SCNNode) {
        if root.childNode(withName: "htKABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKABSoil(on root: SCNNode) {
        if root.childNode(withName: "htKABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKABCloth(on root: SCNNode) {
        if root.childNode(withName: "htKABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKABBase(on root: SCNNode) {
        if root.childNode(withName: "htKABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKABShadow(on root: SCNNode) {
        if root.childNode(withName: "htKABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKABShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLidClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
