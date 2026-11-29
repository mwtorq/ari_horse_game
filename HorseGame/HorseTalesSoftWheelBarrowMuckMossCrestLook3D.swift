import SceneKit
import UIKit

/// Soft HT SoftWheelBarrowMuckMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelBarrowMuckMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmkBlooms(on: root)
        addDmkStems(on: root)
        addDmkLeaves(on: root)
        addDmkBees(on: root)
        addDmkDew(on: root)
        addDmkGrass(on: root)
        addDmkButterfly(on: root)
        addDmkStone(on: root)
        addDmkSoil(on: root)
        addDmkCloth(on: root)
        addDmkBase(on: root)
        addDmkShadow(on: root)
        polishSoftWheelBarrowMuckMossCrestMaterials(on: root)
    }

    private static func addDmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelBarrowMuckMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmkStems(on root: SCNNode) {
        if root.childNode(withName: "htDmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelBarrowMuckMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelBarrowMuckMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmkBees(on root: SCNNode) {
        if root.childNode(withName: "htDmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelBarrowMuckMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmkDew(on root: SCNNode) {
        if root.childNode(withName: "htDmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelBarrowMuckMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelBarrowMuckMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelBarrowMuckMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmkStone(on root: SCNNode) {
        if root.childNode(withName: "htDmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelBarrowMuckMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWheelBarrowMuckMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWheelBarrowMuckMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmkBase(on root: SCNNode) {
        if root.childNode(withName: "htDmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWheelBarrowMuckMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmkShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWheelBarrowMuckMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelBarrowMuckMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
