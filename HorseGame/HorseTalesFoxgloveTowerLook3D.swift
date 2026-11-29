import SceneKit
import UIKit

/// Soft HT FoxgloveTower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFoxgloveTowerLook3D {

    static func applyAll(on root: SCNNode) {
        addFxtBlooms(on: root)
        addFxtStems(on: root)
        addFxtLeaves(on: root)
        addFxtBees(on: root)
        addFxtDew(on: root)
        addFxtGrass(on: root)
        addFxtButterfly(on: root)
        addFxtStone(on: root)
        addFxtSoil(on: root)
        addFxtCloth(on: root)
        addFxtBase(on: root)
        addFxtShadow(on: root)
        polishFoxgloveTowerMaterials(on: root)
    }

    private static func addFxtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFxtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.foxgloveTowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.4, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxtStems(on root: SCNNode) {
        if root.childNode(withName: "htFxtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.foxgloveTowerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.2, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFxtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFxtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.foxgloveTowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.39999999999999997 + Float(i) * 0.12, 0.43000000000000005, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFxtBees(on root: SCNNode) {
        if root.childNode(withName: "htFxtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.foxgloveTowerBee(index: i)
            b.position = SCNVector3(p.x + -0.24999999999999997 + Float(i) * 0.12, 0.5, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxtDew(on root: SCNNode) {
        if root.childNode(withName: "htFxtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.foxgloveTowerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.22, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFxtGrass(on root: SCNNode) {
        if root.childNode(withName: "htFxtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.foxgloveTowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.1, 0.42000000000000004, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFxtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFxtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.foxgloveTowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.2, 0.56, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxtStone(on root: SCNNode) {
        if root.childNode(withName: "htFxtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.foxgloveTowerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFxtSoil(on root: SCNNode) {
        if root.childNode(withName: "htFxtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.foxgloveTowerSoil()
        so.position = SCNVector3(p.x + -0.19999999999999998, 0.03, p.z + -0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFxtCloth(on root: SCNNode) {
        if root.childNode(withName: "htFxtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.foxgloveTowerCloth()
        c.position = SCNVector3(p.x + -0.19999999999999998, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFxtBase(on root: SCNNode) {
        if root.childNode(withName: "htFxtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.foxgloveTowerBase()
        b.position = SCNVector3(p.x + -0.19999999999999998, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFxtShadow(on root: SCNNode) {
        if root.childNode(withName: "htFxtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.foxgloveTowerShadow()
        sh.position = SCNVector3(p.x + -0.19999999999999998, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFoxgloveTowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
