import SceneKit
import UIKit

/// Soft HT SoftSorghumRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorghumRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEBBlooms(on: root)
        addAEBStems(on: root)
        addAEBLeaves(on: root)
        addAEBBees(on: root)
        addAEBDew(on: root)
        addAEBGrass(on: root)
        addAEBButterfly(on: root)
        addAEBStone(on: root)
        addAEBSoil(on: root)
        addAEBCloth(on: root)
        addAEBBase(on: root)
        addAEBShadow(on: root)
        polishSoftSorghumRowMossCrestMaterials(on: root)
    }

    private static func addAEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorghumRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEBStems(on root: SCNNode) {
        if root.childNode(withName: "htAEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorghumRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorghumRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEBBees(on root: SCNNode) {
        if root.childNode(withName: "htAEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorghumRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEBDew(on root: SCNNode) {
        if root.childNode(withName: "htAEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorghumRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorghumRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorghumRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEBStone(on root: SCNNode) {
        if root.childNode(withName: "htAEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorghumRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSorghumRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSorghumRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEBBase(on root: SCNNode) {
        if root.childNode(withName: "htAEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSorghumRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSorghumRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorghumRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
