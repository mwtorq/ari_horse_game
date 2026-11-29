import SceneKit
import UIKit

/// Soft HT SoftManureBeddingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureBeddingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYNBlooms(on: root)
        addGYNStems(on: root)
        addGYNLeaves(on: root)
        addGYNBees(on: root)
        addGYNDew(on: root)
        addGYNGrass(on: root)
        addGYNButterfly(on: root)
        addGYNStone(on: root)
        addGYNSoil(on: root)
        addGYNCloth(on: root)
        addGYNBase(on: root)
        addGYNShadow(on: root)
        polishSoftManureBeddingMossCrestMaterials(on: root)
    }

    private static func addGYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureBeddingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYNStems(on root: SCNNode) {
        if root.childNode(withName: "htGYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureBeddingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureBeddingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYNBees(on root: SCNNode) {
        if root.childNode(withName: "htGYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureBeddingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYNDew(on root: SCNNode) {
        if root.childNode(withName: "htGYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureBeddingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureBeddingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureBeddingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYNStone(on root: SCNNode) {
        if root.childNode(withName: "htGYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureBeddingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureBeddingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureBeddingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYNBase(on root: SCNNode) {
        if root.childNode(withName: "htGYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureBeddingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureBeddingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureBeddingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
