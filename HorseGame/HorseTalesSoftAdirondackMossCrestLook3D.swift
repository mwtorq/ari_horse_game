import SceneKit
import UIKit

/// Soft HT SoftAdirondackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdirondackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZaiBlooms(on: root)
        addZaiStems(on: root)
        addZaiLeaves(on: root)
        addZaiBees(on: root)
        addZaiDew(on: root)
        addZaiGrass(on: root)
        addZaiButterfly(on: root)
        addZaiStone(on: root)
        addZaiSoil(on: root)
        addZaiCloth(on: root)
        addZaiBase(on: root)
        addZaiShadow(on: root)
        polishSoftAdirondackMossCrestMaterials(on: root)
    }

    private static func addZaiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZaiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdirondackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaiStems(on root: SCNNode) {
        if root.childNode(withName: "htZaiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdirondackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZaiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZaiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdirondackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZaiBees(on root: SCNNode) {
        if root.childNode(withName: "htZaiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdirondackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaiDew(on root: SCNNode) {
        if root.childNode(withName: "htZaiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdirondackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZaiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZaiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdirondackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZaiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZaiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdirondackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaiStone(on root: SCNNode) {
        if root.childNode(withName: "htZaiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdirondackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZaiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZaiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdirondackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZaiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdirondackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaiBase(on root: SCNNode) {
        if root.childNode(withName: "htZaiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdirondackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZaiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdirondackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdirondackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
