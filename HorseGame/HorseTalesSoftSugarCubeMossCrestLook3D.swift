import SceneKit
import UIKit

/// Soft HT SoftSugarCubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarCubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVBBlooms(on: root)
        addAVBStems(on: root)
        addAVBLeaves(on: root)
        addAVBBees(on: root)
        addAVBDew(on: root)
        addAVBGrass(on: root)
        addAVBButterfly(on: root)
        addAVBStone(on: root)
        addAVBSoil(on: root)
        addAVBCloth(on: root)
        addAVBBase(on: root)
        addAVBShadow(on: root)
        polishSoftSugarCubeMossCrestMaterials(on: root)
    }

    private static func addAVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarCubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVBStems(on root: SCNNode) {
        if root.childNode(withName: "htAVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarCubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarCubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVBBees(on root: SCNNode) {
        if root.childNode(withName: "htAVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarCubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVBDew(on root: SCNNode) {
        if root.childNode(withName: "htAVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarCubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarCubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarCubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVBStone(on root: SCNNode) {
        if root.childNode(withName: "htAVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarCubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarCubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarCubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVBBase(on root: SCNNode) {
        if root.childNode(withName: "htAVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarCubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarCubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarCubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
