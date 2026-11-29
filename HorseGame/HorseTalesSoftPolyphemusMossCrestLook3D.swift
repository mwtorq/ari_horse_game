import SceneKit
import UIKit

/// Soft HT SoftPolyphemusMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolyphemusMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGvmBlooms(on: root)
        addGvmStems(on: root)
        addGvmLeaves(on: root)
        addGvmBees(on: root)
        addGvmDew(on: root)
        addGvmGrass(on: root)
        addGvmButterfly(on: root)
        addGvmStone(on: root)
        addGvmSoil(on: root)
        addGvmCloth(on: root)
        addGvmBase(on: root)
        addGvmShadow(on: root)
        polishSoftPolyphemusMossCrestMaterials(on: root)
    }

    private static func addGvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolyphemusMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGvmStems(on root: SCNNode) {
        if root.childNode(withName: "htGvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolyphemusMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolyphemusMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGvmBees(on root: SCNNode) {
        if root.childNode(withName: "htGvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolyphemusMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGvmDew(on root: SCNNode) {
        if root.childNode(withName: "htGvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolyphemusMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htGvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolyphemusMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolyphemusMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGvmStone(on root: SCNNode) {
        if root.childNode(withName: "htGvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolyphemusMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htGvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolyphemusMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htGvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolyphemusMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGvmBase(on root: SCNNode) {
        if root.childNode(withName: "htGvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolyphemusMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htGvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGvmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPolyphemusMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolyphemusMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
