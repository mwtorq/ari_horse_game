import SceneKit
import UIKit

/// Soft HT SoftJumpRopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpRopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGejBlooms(on: root)
        addGejStems(on: root)
        addGejLeaves(on: root)
        addGejBees(on: root)
        addGejDew(on: root)
        addGejGrass(on: root)
        addGejButterfly(on: root)
        addGejStone(on: root)
        addGejSoil(on: root)
        addGejCloth(on: root)
        addGejBase(on: root)
        addGejShadow(on: root)
        polishSoftJumpRopeMossCrestMaterials(on: root)
    }

    private static func addGejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpRopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGejStems(on root: SCNNode) {
        if root.childNode(withName: "htGejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpRopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpRopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGejBees(on root: SCNNode) {
        if root.childNode(withName: "htGejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpRopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGejDew(on root: SCNNode) {
        if root.childNode(withName: "htGejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpRopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGejGrass(on root: SCNNode) {
        if root.childNode(withName: "htGejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpRopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpRopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGejStone(on root: SCNNode) {
        if root.childNode(withName: "htGejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpRopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGejSoil(on root: SCNNode) {
        if root.childNode(withName: "htGejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpRopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGejCloth(on root: SCNNode) {
        if root.childNode(withName: "htGejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpRopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGejBase(on root: SCNNode) {
        if root.childNode(withName: "htGejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpRopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGejShadow(on root: SCNNode) {
        if root.childNode(withName: "htGejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGejShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpRopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpRopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
