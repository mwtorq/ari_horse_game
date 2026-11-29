import SceneKit
import UIKit

/// Soft HT SoftJerkyPouchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJerkyPouchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZqiBlooms(on: root)
        addZqiStems(on: root)
        addZqiLeaves(on: root)
        addZqiBees(on: root)
        addZqiDew(on: root)
        addZqiGrass(on: root)
        addZqiButterfly(on: root)
        addZqiStone(on: root)
        addZqiSoil(on: root)
        addZqiCloth(on: root)
        addZqiBase(on: root)
        addZqiShadow(on: root)
        polishSoftJerkyPouchMossCrestMaterials(on: root)
    }

    private static func addZqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJerkyPouchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZqiStems(on root: SCNNode) {
        if root.childNode(withName: "htZqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJerkyPouchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJerkyPouchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZqiBees(on root: SCNNode) {
        if root.childNode(withName: "htZqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJerkyPouchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZqiDew(on root: SCNNode) {
        if root.childNode(withName: "htZqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJerkyPouchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJerkyPouchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJerkyPouchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZqiStone(on root: SCNNode) {
        if root.childNode(withName: "htZqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJerkyPouchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJerkyPouchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJerkyPouchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZqiBase(on root: SCNNode) {
        if root.childNode(withName: "htZqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJerkyPouchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJerkyPouchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJerkyPouchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
