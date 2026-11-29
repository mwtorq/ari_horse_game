import SceneKit
import UIKit

/// Soft HT SoftJumpSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXNBlooms(on: root)
        addAXNStems(on: root)
        addAXNLeaves(on: root)
        addAXNBees(on: root)
        addAXNDew(on: root)
        addAXNGrass(on: root)
        addAXNButterfly(on: root)
        addAXNStone(on: root)
        addAXNSoil(on: root)
        addAXNCloth(on: root)
        addAXNBase(on: root)
        addAXNShadow(on: root)
        polishSoftJumpSaddleMossCrestMaterials(on: root)
    }

    private static func addAXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXNStems(on root: SCNNode) {
        if root.childNode(withName: "htAXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXNBees(on root: SCNNode) {
        if root.childNode(withName: "htAXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXNDew(on root: SCNNode) {
        if root.childNode(withName: "htAXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXNStone(on root: SCNNode) {
        if root.childNode(withName: "htAXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXNBase(on root: SCNNode) {
        if root.childNode(withName: "htAXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
