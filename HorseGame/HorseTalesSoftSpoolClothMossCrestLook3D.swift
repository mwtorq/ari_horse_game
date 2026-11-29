import SceneKit
import UIKit

/// Soft HT SoftSpoolClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBHBlooms(on: root)
        addKBHStems(on: root)
        addKBHLeaves(on: root)
        addKBHBees(on: root)
        addKBHDew(on: root)
        addKBHGrass(on: root)
        addKBHButterfly(on: root)
        addKBHStone(on: root)
        addKBHSoil(on: root)
        addKBHCloth(on: root)
        addKBHBase(on: root)
        addKBHShadow(on: root)
        polishSoftSpoolClothMossCrestMaterials(on: root)
    }

    private static func addKBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBHStems(on root: SCNNode) {
        if root.childNode(withName: "htKBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBHBees(on root: SCNNode) {
        if root.childNode(withName: "htKBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBHDew(on root: SCNNode) {
        if root.childNode(withName: "htKBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBHStone(on root: SCNNode) {
        if root.childNode(withName: "htKBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBHBase(on root: SCNNode) {
        if root.childNode(withName: "htKBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
