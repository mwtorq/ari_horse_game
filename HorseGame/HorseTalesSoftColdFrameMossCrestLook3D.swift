import SceneKit
import UIKit

/// Soft HT SoftColdFrameMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdFrameMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLwiBlooms(on: root)
        addLwiStems(on: root)
        addLwiLeaves(on: root)
        addLwiBees(on: root)
        addLwiDew(on: root)
        addLwiGrass(on: root)
        addLwiButterfly(on: root)
        addLwiStone(on: root)
        addLwiSoil(on: root)
        addLwiCloth(on: root)
        addLwiBase(on: root)
        addLwiShadow(on: root)
        polishSoftColdFrameMossCrestMaterials(on: root)
    }

    private static func addLwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdFrameMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwiStems(on root: SCNNode) {
        if root.childNode(withName: "htLwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdFrameMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdFrameMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLwiBees(on root: SCNNode) {
        if root.childNode(withName: "htLwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdFrameMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwiDew(on root: SCNNode) {
        if root.childNode(withName: "htLwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdFrameMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdFrameMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdFrameMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwiStone(on root: SCNNode) {
        if root.childNode(withName: "htLwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdFrameMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softColdFrameMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softColdFrameMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwiBase(on root: SCNNode) {
        if root.childNode(withName: "htLwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softColdFrameMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softColdFrameMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdFrameMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
