import SceneKit
import UIKit

/// Soft HT DragonflyDart accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDragonflyDartLook3D {

    static func applyAll(on root: SCNNode) {
        addDrgBlooms(on: root)
        addDrgStems(on: root)
        addDrgLeaves(on: root)
        addDrgBees(on: root)
        addDrgDew(on: root)
        addDrgGrass(on: root)
        addDrgButterfly(on: root)
        addDrgStone(on: root)
        addDrgSoil(on: root)
        addDrgCloth(on: root)
        addDrgBase(on: root)
        addDrgShadow(on: root)
        polishDragonflyDartMaterials(on: root)
    }

    private static func addDrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.dragonflyDartBloom(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.12, 0.28, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDrgStems(on root: SCNNode) {
        if root.childNode(withName: "htDrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.dragonflyDartStem(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.12, 0.12, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.dragonflyDartLeaf(index: i)
            l.position = SCNVector3(p.x + 0.3 + Float(i) * 0.12, 0.31000000000000005, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDrgBees(on root: SCNNode) {
        if root.childNode(withName: "htDrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.dragonflyDartBee(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.12, 0.38, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDrgDew(on root: SCNNode) {
        if root.childNode(withName: "htDrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.dragonflyDartDew(index: i)
            d.position = SCNVector3(p.x + 0.39999999999999997 + Float(i) * 0.08, 0.15, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htDrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.dragonflyDartGrass(index: i)
            g.position = SCNVector3(p.x + 0.24999999999999997 + Float(i) * 0.1, 0.30000000000000004, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.dragonflyDartButterfly(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.2, 0.44, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDrgStone(on root: SCNNode) {
        if root.childNode(withName: "htDrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.dragonflyDartStone(index: i)
            st.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htDrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.dragonflyDartSoil()
        so.position = SCNVector3(p.x + 0.5, 0.03, p.z + 0.75)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htDrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.dragonflyDartCloth()
        c.position = SCNVector3(p.x + 0.5, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDrgBase(on root: SCNNode) {
        if root.childNode(withName: "htDrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.dragonflyDartBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htDrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrgShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.dragonflyDartShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDragonflyDartMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
