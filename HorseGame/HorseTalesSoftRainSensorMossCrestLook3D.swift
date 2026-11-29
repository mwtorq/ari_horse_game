import SceneKit
import UIKit

/// Soft HT SoftRainSensorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainSensorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQHBlooms(on: root)
        addDQHStems(on: root)
        addDQHLeaves(on: root)
        addDQHBees(on: root)
        addDQHDew(on: root)
        addDQHGrass(on: root)
        addDQHButterfly(on: root)
        addDQHStone(on: root)
        addDQHSoil(on: root)
        addDQHCloth(on: root)
        addDQHBase(on: root)
        addDQHShadow(on: root)
        polishSoftRainSensorMossCrestMaterials(on: root)
    }

    private static func addDQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainSensorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQHStems(on root: SCNNode) {
        if root.childNode(withName: "htDQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainSensorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainSensorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQHBees(on root: SCNNode) {
        if root.childNode(withName: "htDQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainSensorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQHDew(on root: SCNNode) {
        if root.childNode(withName: "htDQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainSensorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainSensorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainSensorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQHStone(on root: SCNNode) {
        if root.childNode(withName: "htDQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainSensorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainSensorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainSensorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQHBase(on root: SCNNode) {
        if root.childNode(withName: "htDQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainSensorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainSensorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainSensorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
