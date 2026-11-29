import SceneKit
import UIKit

/// Soft HT SoftAnorthositeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnorthositeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVwiBlooms(on: root)
        addVwiStems(on: root)
        addVwiLeaves(on: root)
        addVwiBees(on: root)
        addVwiDew(on: root)
        addVwiGrass(on: root)
        addVwiButterfly(on: root)
        addVwiStone(on: root)
        addVwiSoil(on: root)
        addVwiCloth(on: root)
        addVwiBase(on: root)
        addVwiShadow(on: root)
        polishSoftAnorthositeMossCrestMaterials(on: root)
    }

    private static func addVwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnorthositeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVwiStems(on root: SCNNode) {
        if root.childNode(withName: "htVwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnorthositeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnorthositeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVwiBees(on root: SCNNode) {
        if root.childNode(withName: "htVwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnorthositeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVwiDew(on root: SCNNode) {
        if root.childNode(withName: "htVwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnorthositeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnorthositeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnorthositeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVwiStone(on root: SCNNode) {
        if root.childNode(withName: "htVwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnorthositeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnorthositeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnorthositeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVwiBase(on root: SCNNode) {
        if root.childNode(withName: "htVwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnorthositeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVwiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAnorthositeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnorthositeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
