import SceneKit
import UIKit

/// Soft HT SoftAlectoriaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlectoriaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKaiBlooms(on: root)
        addKaiStems(on: root)
        addKaiLeaves(on: root)
        addKaiBees(on: root)
        addKaiDew(on: root)
        addKaiGrass(on: root)
        addKaiButterfly(on: root)
        addKaiStone(on: root)
        addKaiSoil(on: root)
        addKaiCloth(on: root)
        addKaiBase(on: root)
        addKaiShadow(on: root)
        polishSoftAlectoriaCrestMaterials(on: root)
    }

    private static func addKaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlectoriaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKaiStems(on root: SCNNode) {
        if root.childNode(withName: "htKaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlectoriaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlectoriaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKaiBees(on root: SCNNode) {
        if root.childNode(withName: "htKaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlectoriaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKaiDew(on root: SCNNode) {
        if root.childNode(withName: "htKaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlectoriaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlectoriaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlectoriaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKaiStone(on root: SCNNode) {
        if root.childNode(withName: "htKaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlectoriaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlectoriaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlectoriaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKaiBase(on root: SCNNode) {
        if root.childNode(withName: "htKaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlectoriaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlectoriaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlectoriaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
