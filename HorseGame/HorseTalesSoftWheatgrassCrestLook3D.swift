import SceneKit
import UIKit

/// Soft HT SoftWheatgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheatgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWgcBlooms(on: root)
        addWgcStems(on: root)
        addWgcLeaves(on: root)
        addWgcBees(on: root)
        addWgcDew(on: root)
        addWgcGrass(on: root)
        addWgcButterfly(on: root)
        addWgcStone(on: root)
        addWgcSoil(on: root)
        addWgcCloth(on: root)
        addWgcBase(on: root)
        addWgcShadow(on: root)
        polishSoftWheatgrassCrestMaterials(on: root)
    }

    private static func addWgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheatgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgcStems(on root: SCNNode) {
        if root.childNode(withName: "htWgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheatgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheatgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWgcBees(on root: SCNNode) {
        if root.childNode(withName: "htWgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheatgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgcDew(on root: SCNNode) {
        if root.childNode(withName: "htWgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheatgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htWgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheatgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheatgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWgcStone(on root: SCNNode) {
        if root.childNode(withName: "htWgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheatgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htWgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheatgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htWgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheatgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgcBase(on root: SCNNode) {
        if root.childNode(withName: "htWgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheatgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htWgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWgcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWheatgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheatgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
