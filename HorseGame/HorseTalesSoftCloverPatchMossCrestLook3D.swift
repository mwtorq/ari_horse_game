import SceneKit
import UIKit

/// Soft HT SoftCloverPatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloverPatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUkxBlooms(on: root)
        addUkxStems(on: root)
        addUkxLeaves(on: root)
        addUkxBees(on: root)
        addUkxDew(on: root)
        addUkxGrass(on: root)
        addUkxButterfly(on: root)
        addUkxStone(on: root)
        addUkxSoil(on: root)
        addUkxCloth(on: root)
        addUkxBase(on: root)
        addUkxShadow(on: root)
        polishSoftCloverPatchMossCrestMaterials(on: root)
    }

    private static func addUkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloverPatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkxStems(on root: SCNNode) {
        if root.childNode(withName: "htUkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloverPatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloverPatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUkxBees(on root: SCNNode) {
        if root.childNode(withName: "htUkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloverPatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkxDew(on root: SCNNode) {
        if root.childNode(withName: "htUkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloverPatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htUkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloverPatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloverPatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUkxStone(on root: SCNNode) {
        if root.childNode(withName: "htUkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloverPatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htUkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCloverPatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htUkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCloverPatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkxBase(on root: SCNNode) {
        if root.childNode(withName: "htUkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCloverPatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htUkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUkxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCloverPatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloverPatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
