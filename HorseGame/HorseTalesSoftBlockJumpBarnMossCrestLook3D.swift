import SceneKit
import UIKit

/// Soft HT SoftBlockJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlockJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNNBlooms(on: root)
        addFNNStems(on: root)
        addFNNLeaves(on: root)
        addFNNBees(on: root)
        addFNNDew(on: root)
        addFNNGrass(on: root)
        addFNNButterfly(on: root)
        addFNNStone(on: root)
        addFNNSoil(on: root)
        addFNNCloth(on: root)
        addFNNBase(on: root)
        addFNNShadow(on: root)
        polishSoftBlockJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlockJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNNStems(on root: SCNNode) {
        if root.childNode(withName: "htFNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlockJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlockJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNNBees(on root: SCNNode) {
        if root.childNode(withName: "htFNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlockJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNNDew(on root: SCNNode) {
        if root.childNode(withName: "htFNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlockJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlockJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlockJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNNStone(on root: SCNNode) {
        if root.childNode(withName: "htFNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlockJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlockJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlockJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNNBase(on root: SCNNode) {
        if root.childNode(withName: "htFNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlockJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlockJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlockJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
