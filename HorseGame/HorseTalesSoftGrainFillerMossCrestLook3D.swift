import SceneKit
import UIKit

/// Soft HT SoftGrainFillerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainFillerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGBBlooms(on: root)
        addDGBStems(on: root)
        addDGBLeaves(on: root)
        addDGBBees(on: root)
        addDGBDew(on: root)
        addDGBGrass(on: root)
        addDGBButterfly(on: root)
        addDGBStone(on: root)
        addDGBSoil(on: root)
        addDGBCloth(on: root)
        addDGBBase(on: root)
        addDGBShadow(on: root)
        polishSoftGrainFillerMossCrestMaterials(on: root)
    }

    private static func addDGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainFillerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGBStems(on root: SCNNode) {
        if root.childNode(withName: "htDGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainFillerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainFillerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGBBees(on root: SCNNode) {
        if root.childNode(withName: "htDGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainFillerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGBDew(on root: SCNNode) {
        if root.childNode(withName: "htDGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainFillerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainFillerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainFillerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGBStone(on root: SCNNode) {
        if root.childNode(withName: "htDGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainFillerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainFillerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainFillerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGBBase(on root: SCNNode) {
        if root.childNode(withName: "htDGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainFillerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrainFillerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainFillerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
