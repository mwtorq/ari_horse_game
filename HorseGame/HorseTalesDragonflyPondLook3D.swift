import SceneKit
import UIKit

/// Soft HT DragonflyPond accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDragonflyPondLook3D {

    static func applyAll(on root: SCNNode) {
        addDfpBlooms(on: root)
        addDfpStems(on: root)
        addDfpLeaves(on: root)
        addDfpBees(on: root)
        addDfpDew(on: root)
        addDfpGrass(on: root)
        addDfpButterfly(on: root)
        addDfpStone(on: root)
        addDfpSoil(on: root)
        addDfpCloth(on: root)
        addDfpBase(on: root)
        addDfpShadow(on: root)
        polishDragonflyPondMaterials(on: root)
    }

    private static func addDfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.dragonflyPondBloom(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.2, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfpStems(on root: SCNNode) {
        if root.childNode(withName: "htDfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.dragonflyPondStem(index: i)
            st.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.1, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.dragonflyPondLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.23, p.z + -0.39999999999999997)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDfpBees(on root: SCNNode) {
        if root.childNode(withName: "htDfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.dragonflyPondBee(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.32, p.z + -0.24999999999999997)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfpDew(on root: SCNNode) {
        if root.childNode(withName: "htDfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.dragonflyPondDew(index: i)
            d.position = SCNVector3(p.x + 0.6000000000000001 + Float(i) * 0.08, 0.12, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htDfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.dragonflyPondGrass(index: i)
            g.position = SCNVector3(p.x + 0.45000000000000007 + Float(i) * 0.1, 0.22, p.z + -0.44999999999999996)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.dragonflyPondButterfly(index: i)
            b.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.2, 0.38, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfpStone(on root: SCNNode) {
        if root.childNode(withName: "htDfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.dragonflyPondStone(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i) * 0.18, 0.05, p.z + -0.19999999999999998)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htDfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.dragonflyPondSoil()
        so.position = SCNVector3(p.x + 0.7000000000000001, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htDfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.dragonflyPondCloth()
        c.position = SCNVector3(p.x + 0.7000000000000001, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDfpBase(on root: SCNNode) {
        if root.childNode(withName: "htDfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.dragonflyPondBase()
        b.position = SCNVector3(p.x + 0.7000000000000001, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htDfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfpShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.dragonflyPondShadow()
        sh.position = SCNVector3(p.x + 0.7000000000000001, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDragonflyPondMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
