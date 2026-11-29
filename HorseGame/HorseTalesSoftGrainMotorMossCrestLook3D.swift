import SceneKit
import UIKit

/// Soft HT SoftGrainMotorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainMotorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUYBlooms(on: root)
        addGUYStems(on: root)
        addGUYLeaves(on: root)
        addGUYBees(on: root)
        addGUYDew(on: root)
        addGUYGrass(on: root)
        addGUYButterfly(on: root)
        addGUYStone(on: root)
        addGUYSoil(on: root)
        addGUYCloth(on: root)
        addGUYBase(on: root)
        addGUYShadow(on: root)
        polishSoftGrainMotorMossCrestMaterials(on: root)
    }

    private static func addGUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainMotorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUYStems(on root: SCNNode) {
        if root.childNode(withName: "htGUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainMotorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainMotorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUYBees(on root: SCNNode) {
        if root.childNode(withName: "htGUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainMotorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUYDew(on root: SCNNode) {
        if root.childNode(withName: "htGUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainMotorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainMotorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainMotorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUYStone(on root: SCNNode) {
        if root.childNode(withName: "htGUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainMotorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainMotorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainMotorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUYBase(on root: SCNNode) {
        if root.childNode(withName: "htGUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainMotorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainMotorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainMotorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
