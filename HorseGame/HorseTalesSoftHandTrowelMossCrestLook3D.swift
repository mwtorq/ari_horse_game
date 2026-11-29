import SceneKit
import UIKit

/// Soft HT SoftHandTrowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandTrowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGwiBlooms(on: root)
        addGwiStems(on: root)
        addGwiLeaves(on: root)
        addGwiBees(on: root)
        addGwiDew(on: root)
        addGwiGrass(on: root)
        addGwiButterfly(on: root)
        addGwiStone(on: root)
        addGwiSoil(on: root)
        addGwiCloth(on: root)
        addGwiBase(on: root)
        addGwiShadow(on: root)
        polishSoftHandTrowelMossCrestMaterials(on: root)
    }

    private static func addGwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandTrowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGwiStems(on root: SCNNode) {
        if root.childNode(withName: "htGwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandTrowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandTrowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGwiBees(on root: SCNNode) {
        if root.childNode(withName: "htGwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandTrowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGwiDew(on root: SCNNode) {
        if root.childNode(withName: "htGwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandTrowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandTrowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandTrowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGwiStone(on root: SCNNode) {
        if root.childNode(withName: "htGwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandTrowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHandTrowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHandTrowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGwiBase(on root: SCNNode) {
        if root.childNode(withName: "htGwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHandTrowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGwiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHandTrowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandTrowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
