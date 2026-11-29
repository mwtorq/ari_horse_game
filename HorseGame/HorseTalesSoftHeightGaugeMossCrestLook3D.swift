import SceneKit
import UIKit

/// Soft HT SoftHeightGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeightGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFNBlooms(on: root)
        addEFNStems(on: root)
        addEFNLeaves(on: root)
        addEFNBees(on: root)
        addEFNDew(on: root)
        addEFNGrass(on: root)
        addEFNButterfly(on: root)
        addEFNStone(on: root)
        addEFNSoil(on: root)
        addEFNCloth(on: root)
        addEFNBase(on: root)
        addEFNShadow(on: root)
        polishSoftHeightGaugeMossCrestMaterials(on: root)
    }

    private static func addEFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeightGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFNStems(on root: SCNNode) {
        if root.childNode(withName: "htEFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeightGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeightGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFNBees(on root: SCNNode) {
        if root.childNode(withName: "htEFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeightGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFNDew(on root: SCNNode) {
        if root.childNode(withName: "htEFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeightGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeightGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeightGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFNStone(on root: SCNNode) {
        if root.childNode(withName: "htEFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeightGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeightGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeightGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFNBase(on root: SCNNode) {
        if root.childNode(withName: "htEFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeightGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHeightGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeightGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
