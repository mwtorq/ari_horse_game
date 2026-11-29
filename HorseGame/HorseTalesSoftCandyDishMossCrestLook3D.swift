import SceneKit
import UIKit

/// Soft HT SoftCandyDishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCandyDishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWVBlooms(on: root)
        addDWVStems(on: root)
        addDWVLeaves(on: root)
        addDWVBees(on: root)
        addDWVDew(on: root)
        addDWVGrass(on: root)
        addDWVButterfly(on: root)
        addDWVStone(on: root)
        addDWVSoil(on: root)
        addDWVCloth(on: root)
        addDWVBase(on: root)
        addDWVShadow(on: root)
        polishSoftCandyDishMossCrestMaterials(on: root)
    }

    private static func addDWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCandyDishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWVStems(on root: SCNNode) {
        if root.childNode(withName: "htDWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCandyDishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCandyDishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWVBees(on root: SCNNode) {
        if root.childNode(withName: "htDWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCandyDishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWVDew(on root: SCNNode) {
        if root.childNode(withName: "htDWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCandyDishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCandyDishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCandyDishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWVStone(on root: SCNNode) {
        if root.childNode(withName: "htDWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCandyDishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCandyDishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCandyDishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWVBase(on root: SCNNode) {
        if root.childNode(withName: "htDWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCandyDishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCandyDishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCandyDishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
