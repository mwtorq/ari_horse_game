import SceneKit
import UIKit

/// Soft HT SoftTuckermannopsisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTuckermannopsisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUaiBlooms(on: root)
        addUaiStems(on: root)
        addUaiLeaves(on: root)
        addUaiBees(on: root)
        addUaiDew(on: root)
        addUaiGrass(on: root)
        addUaiButterfly(on: root)
        addUaiStone(on: root)
        addUaiSoil(on: root)
        addUaiCloth(on: root)
        addUaiBase(on: root)
        addUaiShadow(on: root)
        polishSoftTuckermannopsisCrestMaterials(on: root)
    }

    private static func addUaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTuckermannopsisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUaiStems(on root: SCNNode) {
        if root.childNode(withName: "htUaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTuckermannopsisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTuckermannopsisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUaiBees(on root: SCNNode) {
        if root.childNode(withName: "htUaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTuckermannopsisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUaiDew(on root: SCNNode) {
        if root.childNode(withName: "htUaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTuckermannopsisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTuckermannopsisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTuckermannopsisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUaiStone(on root: SCNNode) {
        if root.childNode(withName: "htUaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTuckermannopsisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTuckermannopsisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTuckermannopsisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUaiBase(on root: SCNNode) {
        if root.childNode(withName: "htUaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTuckermannopsisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUaiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTuckermannopsisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTuckermannopsisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
