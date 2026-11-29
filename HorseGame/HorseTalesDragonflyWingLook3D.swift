import SceneKit
import UIKit

/// Soft HT DragonflyWing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDragonflyWingLook3D {

    static func applyAll(on root: SCNNode) {
        addDfwBlooms(on: root)
        addDfwStems(on: root)
        addDfwLeaves(on: root)
        addDfwBees(on: root)
        addDfwDew(on: root)
        addDfwGrass(on: root)
        addDfwButterfly(on: root)
        addDfwStone(on: root)
        addDfwSoil(on: root)
        addDfwCloth(on: root)
        addDfwBase(on: root)
        addDfwShadow(on: root)
        polishDragonflyWingMaterials(on: root)
    }

    private static func addDfwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDfwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.dragonflyWingBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.3, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfwStems(on root: SCNNode) {
        if root.childNode(withName: "htDfwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.dragonflyWingStem(index: i)
            st.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.14, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDfwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.dragonflyWingLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.32999999999999996, p.z + -0.6000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDfwBees(on root: SCNNode) {
        if root.childNode(withName: "htDfwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.dragonflyWingBee(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.12, 0.4, p.z + -0.45000000000000007)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfwDew(on root: SCNNode) {
        if root.childNode(withName: "htDfwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.dragonflyWingDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.18, p.z + -0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDfwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDfwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.dragonflyWingGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.32, p.z + -0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDfwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDfwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.dragonflyWingButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.46, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfwStone(on root: SCNNode) {
        if root.childNode(withName: "htDfwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.dragonflyWingStone(index: i)
            st.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + -0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDfwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.dragonflyWingSoil()
        so.position = SCNVector3(p.x + -0.15, 0.03, p.z + -0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDfwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDfwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.dragonflyWingCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + -0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDfwBase(on root: SCNNode) {
        if root.childNode(withName: "htDfwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.dragonflyWingBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + -0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDfwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDfwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfwShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.dragonflyWingShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + -0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDragonflyWingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
