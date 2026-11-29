import SceneKit
import UIKit

/// Soft HT SoftCarbonatiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarbonatiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUwiBlooms(on: root)
        addUwiStems(on: root)
        addUwiLeaves(on: root)
        addUwiBees(on: root)
        addUwiDew(on: root)
        addUwiGrass(on: root)
        addUwiButterfly(on: root)
        addUwiStone(on: root)
        addUwiSoil(on: root)
        addUwiCloth(on: root)
        addUwiBase(on: root)
        addUwiShadow(on: root)
        polishSoftCarbonatiteMossCrestMaterials(on: root)
    }

    private static func addUwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarbonatiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUwiStems(on root: SCNNode) {
        if root.childNode(withName: "htUwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarbonatiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarbonatiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUwiBees(on root: SCNNode) {
        if root.childNode(withName: "htUwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarbonatiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUwiDew(on root: SCNNode) {
        if root.childNode(withName: "htUwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarbonatiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarbonatiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarbonatiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUwiStone(on root: SCNNode) {
        if root.childNode(withName: "htUwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarbonatiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarbonatiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarbonatiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUwiBase(on root: SCNNode) {
        if root.childNode(withName: "htUwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarbonatiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUwiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCarbonatiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarbonatiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
