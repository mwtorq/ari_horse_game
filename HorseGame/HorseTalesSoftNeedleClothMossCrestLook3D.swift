import SceneKit
import UIKit

/// Soft HT SoftNeedleClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCNBlooms(on: root)
        addKCNStems(on: root)
        addKCNLeaves(on: root)
        addKCNBees(on: root)
        addKCNDew(on: root)
        addKCNGrass(on: root)
        addKCNButterfly(on: root)
        addKCNStone(on: root)
        addKCNSoil(on: root)
        addKCNCloth(on: root)
        addKCNBase(on: root)
        addKCNShadow(on: root)
        polishSoftNeedleClothMossCrestMaterials(on: root)
    }

    private static func addKCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCNStems(on root: SCNNode) {
        if root.childNode(withName: "htKCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCNBees(on root: SCNNode) {
        if root.childNode(withName: "htKCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCNDew(on root: SCNNode) {
        if root.childNode(withName: "htKCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCNStone(on root: SCNNode) {
        if root.childNode(withName: "htKCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCNBase(on root: SCNNode) {
        if root.childNode(withName: "htKCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
