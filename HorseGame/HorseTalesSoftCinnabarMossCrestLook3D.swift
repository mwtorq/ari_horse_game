import SceneKit
import UIKit

/// Soft HT SoftCinnabarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinnabarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCqiBlooms(on: root)
        addCqiStems(on: root)
        addCqiLeaves(on: root)
        addCqiBees(on: root)
        addCqiDew(on: root)
        addCqiGrass(on: root)
        addCqiButterfly(on: root)
        addCqiStone(on: root)
        addCqiSoil(on: root)
        addCqiCloth(on: root)
        addCqiBase(on: root)
        addCqiShadow(on: root)
        polishSoftCinnabarMossCrestMaterials(on: root)
    }

    private static func addCqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinnabarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqiStems(on root: SCNNode) {
        if root.childNode(withName: "htCqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinnabarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinnabarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCqiBees(on root: SCNNode) {
        if root.childNode(withName: "htCqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinnabarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqiDew(on root: SCNNode) {
        if root.childNode(withName: "htCqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinnabarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinnabarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinnabarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqiStone(on root: SCNNode) {
        if root.childNode(withName: "htCqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinnabarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinnabarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinnabarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqiBase(on root: SCNNode) {
        if root.childNode(withName: "htCqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinnabarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCinnabarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinnabarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
