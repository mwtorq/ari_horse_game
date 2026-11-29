import SceneKit
import UIKit

/// Soft HT SoftMaskingTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaskingTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGZBlooms(on: root)
        addDGZStems(on: root)
        addDGZLeaves(on: root)
        addDGZBees(on: root)
        addDGZDew(on: root)
        addDGZGrass(on: root)
        addDGZButterfly(on: root)
        addDGZStone(on: root)
        addDGZSoil(on: root)
        addDGZCloth(on: root)
        addDGZBase(on: root)
        addDGZShadow(on: root)
        polishSoftMaskingTapeMossCrestMaterials(on: root)
    }

    private static func addDGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaskingTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGZStems(on root: SCNNode) {
        if root.childNode(withName: "htDGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaskingTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaskingTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGZBees(on root: SCNNode) {
        if root.childNode(withName: "htDGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaskingTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGZDew(on root: SCNNode) {
        if root.childNode(withName: "htDGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaskingTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaskingTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaskingTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGZStone(on root: SCNNode) {
        if root.childNode(withName: "htDGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaskingTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaskingTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaskingTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGZBase(on root: SCNNode) {
        if root.childNode(withName: "htDGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaskingTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaskingTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaskingTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
