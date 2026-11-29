import SceneKit
import UIKit

/// Soft HT SoftIlmeniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIlmeniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKqiBlooms(on: root)
        addKqiStems(on: root)
        addKqiLeaves(on: root)
        addKqiBees(on: root)
        addKqiDew(on: root)
        addKqiGrass(on: root)
        addKqiButterfly(on: root)
        addKqiStone(on: root)
        addKqiSoil(on: root)
        addKqiCloth(on: root)
        addKqiBase(on: root)
        addKqiShadow(on: root)
        polishSoftIlmeniteMossCrestMaterials(on: root)
    }

    private static func addKqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIlmeniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKqiStems(on root: SCNNode) {
        if root.childNode(withName: "htKqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIlmeniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIlmeniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKqiBees(on root: SCNNode) {
        if root.childNode(withName: "htKqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIlmeniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKqiDew(on root: SCNNode) {
        if root.childNode(withName: "htKqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIlmeniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIlmeniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIlmeniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKqiStone(on root: SCNNode) {
        if root.childNode(withName: "htKqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIlmeniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIlmeniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIlmeniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKqiBase(on root: SCNNode) {
        if root.childNode(withName: "htKqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIlmeniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIlmeniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIlmeniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
