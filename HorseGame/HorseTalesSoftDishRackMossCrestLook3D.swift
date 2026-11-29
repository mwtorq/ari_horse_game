import SceneKit
import UIKit

/// Soft HT SoftDishRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDishRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYNBlooms(on: root)
        addDYNStems(on: root)
        addDYNLeaves(on: root)
        addDYNBees(on: root)
        addDYNDew(on: root)
        addDYNGrass(on: root)
        addDYNButterfly(on: root)
        addDYNStone(on: root)
        addDYNSoil(on: root)
        addDYNCloth(on: root)
        addDYNBase(on: root)
        addDYNShadow(on: root)
        polishSoftDishRackMossCrestMaterials(on: root)
    }

    private static func addDYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDishRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYNStems(on root: SCNNode) {
        if root.childNode(withName: "htDYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDishRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDishRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYNBees(on root: SCNNode) {
        if root.childNode(withName: "htDYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDishRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYNDew(on root: SCNNode) {
        if root.childNode(withName: "htDYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDishRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDishRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDishRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYNStone(on root: SCNNode) {
        if root.childNode(withName: "htDYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDishRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDishRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDishRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYNBase(on root: SCNNode) {
        if root.childNode(withName: "htDYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDishRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDishRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDishRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
