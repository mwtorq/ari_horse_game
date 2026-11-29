import SceneKit
import UIKit

/// Soft HT SoftMixedgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMixedgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMgcBlooms(on: root)
        addMgcStems(on: root)
        addMgcLeaves(on: root)
        addMgcBees(on: root)
        addMgcDew(on: root)
        addMgcGrass(on: root)
        addMgcButterfly(on: root)
        addMgcStone(on: root)
        addMgcSoil(on: root)
        addMgcCloth(on: root)
        addMgcBase(on: root)
        addMgcShadow(on: root)
        polishSoftMixedgrassCrestMaterials(on: root)
    }

    private static func addMgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMixedgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgcStems(on root: SCNNode) {
        if root.childNode(withName: "htMgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMixedgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMixedgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMgcBees(on root: SCNNode) {
        if root.childNode(withName: "htMgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMixedgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgcDew(on root: SCNNode) {
        if root.childNode(withName: "htMgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMixedgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htMgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMixedgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMixedgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgcStone(on root: SCNNode) {
        if root.childNode(withName: "htMgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMixedgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htMgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMixedgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htMgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMixedgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgcBase(on root: SCNNode) {
        if root.childNode(withName: "htMgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMixedgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htMgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMixedgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMixedgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
