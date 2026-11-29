import SceneKit
import UIKit

/// Soft HT SoftKneePadsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKneePadsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXWBlooms(on: root)
        addCXWStems(on: root)
        addCXWLeaves(on: root)
        addCXWBees(on: root)
        addCXWDew(on: root)
        addCXWGrass(on: root)
        addCXWButterfly(on: root)
        addCXWStone(on: root)
        addCXWSoil(on: root)
        addCXWCloth(on: root)
        addCXWBase(on: root)
        addCXWShadow(on: root)
        polishSoftKneePadsMossCrestMaterials(on: root)
    }

    private static func addCXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softKneePadsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXWStems(on root: SCNNode) {
        if root.childNode(withName: "htCXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softKneePadsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softKneePadsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXWBees(on root: SCNNode) {
        if root.childNode(withName: "htCXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softKneePadsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXWDew(on root: SCNNode) {
        if root.childNode(withName: "htCXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softKneePadsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softKneePadsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softKneePadsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXWStone(on root: SCNNode) {
        if root.childNode(withName: "htCXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softKneePadsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKneePadsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKneePadsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXWBase(on root: SCNNode) {
        if root.childNode(withName: "htCXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKneePadsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKneePadsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKneePadsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
