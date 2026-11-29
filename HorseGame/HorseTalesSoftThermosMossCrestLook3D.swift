import SceneKit
import UIKit

/// Soft HT SoftThermosMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermosMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbuBlooms(on: root)
        addPbuStems(on: root)
        addPbuLeaves(on: root)
        addPbuBees(on: root)
        addPbuDew(on: root)
        addPbuGrass(on: root)
        addPbuButterfly(on: root)
        addPbuStone(on: root)
        addPbuSoil(on: root)
        addPbuCloth(on: root)
        addPbuBase(on: root)
        addPbuShadow(on: root)
        polishSoftThermosMossCrestMaterials(on: root)
    }

    private static func addPbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermosMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbuStems(on root: SCNNode) {
        if root.childNode(withName: "htPbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermosMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermosMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbuBees(on root: SCNNode) {
        if root.childNode(withName: "htPbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermosMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbuDew(on root: SCNNode) {
        if root.childNode(withName: "htPbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermosMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermosMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermosMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbuStone(on root: SCNNode) {
        if root.childNode(withName: "htPbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermosMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermosMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermosMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbuBase(on root: SCNNode) {
        if root.childNode(withName: "htPbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermosMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermosMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermosMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
