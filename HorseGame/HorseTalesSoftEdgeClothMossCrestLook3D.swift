import SceneKit
import UIKit

/// Soft HT SoftEdgeClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJXBlooms(on: root)
        addKJXStems(on: root)
        addKJXLeaves(on: root)
        addKJXBees(on: root)
        addKJXDew(on: root)
        addKJXGrass(on: root)
        addKJXButterfly(on: root)
        addKJXStone(on: root)
        addKJXSoil(on: root)
        addKJXCloth(on: root)
        addKJXBase(on: root)
        addKJXShadow(on: root)
        polishSoftEdgeClothMossCrestMaterials(on: root)
    }

    private static func addKJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJXStems(on root: SCNNode) {
        if root.childNode(withName: "htKJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJXBees(on root: SCNNode) {
        if root.childNode(withName: "htKJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJXDew(on root: SCNNode) {
        if root.childNode(withName: "htKJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJXStone(on root: SCNNode) {
        if root.childNode(withName: "htKJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJXBase(on root: SCNNode) {
        if root.childNode(withName: "htKJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
