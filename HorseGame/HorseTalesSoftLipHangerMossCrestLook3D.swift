import SceneKit
import UIKit

/// Soft HT SoftLipHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLNBlooms(on: root)
        addKLNStems(on: root)
        addKLNLeaves(on: root)
        addKLNBees(on: root)
        addKLNDew(on: root)
        addKLNGrass(on: root)
        addKLNButterfly(on: root)
        addKLNStone(on: root)
        addKLNSoil(on: root)
        addKLNCloth(on: root)
        addKLNBase(on: root)
        addKLNShadow(on: root)
        polishSoftLipHangerMossCrestMaterials(on: root)
    }

    private static func addKLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLNStems(on root: SCNNode) {
        if root.childNode(withName: "htKLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLNBees(on root: SCNNode) {
        if root.childNode(withName: "htKLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLNDew(on root: SCNNode) {
        if root.childNode(withName: "htKLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLNStone(on root: SCNNode) {
        if root.childNode(withName: "htKLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLNBase(on root: SCNNode) {
        if root.childNode(withName: "htKLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
