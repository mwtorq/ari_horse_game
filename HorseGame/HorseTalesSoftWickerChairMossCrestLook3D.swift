import SceneKit
import UIKit

/// Soft HT SoftWickerChairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWickerChairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYaiBlooms(on: root)
        addYaiStems(on: root)
        addYaiLeaves(on: root)
        addYaiBees(on: root)
        addYaiDew(on: root)
        addYaiGrass(on: root)
        addYaiButterfly(on: root)
        addYaiStone(on: root)
        addYaiSoil(on: root)
        addYaiCloth(on: root)
        addYaiBase(on: root)
        addYaiShadow(on: root)
        polishSoftWickerChairMossCrestMaterials(on: root)
    }

    private static func addYaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWickerChairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaiStems(on root: SCNNode) {
        if root.childNode(withName: "htYaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWickerChairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWickerChairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYaiBees(on root: SCNNode) {
        if root.childNode(withName: "htYaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWickerChairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaiDew(on root: SCNNode) {
        if root.childNode(withName: "htYaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWickerChairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWickerChairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWickerChairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaiStone(on root: SCNNode) {
        if root.childNode(withName: "htYaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWickerChairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWickerChairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWickerChairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaiBase(on root: SCNNode) {
        if root.childNode(withName: "htYaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWickerChairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWickerChairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWickerChairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
