import SceneKit
import UIKit

/// Soft HT SoftEyeNeedleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeNeedleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFNBlooms(on: root)
        addKFNStems(on: root)
        addKFNLeaves(on: root)
        addKFNBees(on: root)
        addKFNDew(on: root)
        addKFNGrass(on: root)
        addKFNButterfly(on: root)
        addKFNStone(on: root)
        addKFNSoil(on: root)
        addKFNCloth(on: root)
        addKFNBase(on: root)
        addKFNShadow(on: root)
        polishSoftEyeNeedleMossCrestMaterials(on: root)
    }

    private static func addKFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeNeedleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFNStems(on root: SCNNode) {
        if root.childNode(withName: "htKFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeNeedleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeNeedleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFNBees(on root: SCNNode) {
        if root.childNode(withName: "htKFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeNeedleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFNDew(on root: SCNNode) {
        if root.childNode(withName: "htKFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeNeedleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeNeedleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeNeedleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFNStone(on root: SCNNode) {
        if root.childNode(withName: "htKFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeNeedleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeNeedleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeNeedleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFNBase(on root: SCNNode) {
        if root.childNode(withName: "htKFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeNeedleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEyeNeedleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeNeedleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
