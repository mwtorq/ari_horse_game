import SceneKit
import UIKit

/// Soft HT SoftChromiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChromiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLqiBlooms(on: root)
        addLqiStems(on: root)
        addLqiLeaves(on: root)
        addLqiBees(on: root)
        addLqiDew(on: root)
        addLqiGrass(on: root)
        addLqiButterfly(on: root)
        addLqiStone(on: root)
        addLqiSoil(on: root)
        addLqiCloth(on: root)
        addLqiBase(on: root)
        addLqiShadow(on: root)
        polishSoftChromiteMossCrestMaterials(on: root)
    }

    private static func addLqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChromiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqiStems(on root: SCNNode) {
        if root.childNode(withName: "htLqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChromiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChromiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLqiBees(on root: SCNNode) {
        if root.childNode(withName: "htLqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChromiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqiDew(on root: SCNNode) {
        if root.childNode(withName: "htLqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChromiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChromiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChromiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqiStone(on root: SCNNode) {
        if root.childNode(withName: "htLqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChromiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChromiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChromiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqiBase(on root: SCNNode) {
        if root.childNode(withName: "htLqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChromiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChromiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChromiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
