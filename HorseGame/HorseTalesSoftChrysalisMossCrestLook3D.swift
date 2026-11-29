import SceneKit
import UIKit

/// Soft HT SoftChrysalisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChrysalisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRvmBlooms(on: root)
        addRvmStems(on: root)
        addRvmLeaves(on: root)
        addRvmBees(on: root)
        addRvmDew(on: root)
        addRvmGrass(on: root)
        addRvmButterfly(on: root)
        addRvmStone(on: root)
        addRvmSoil(on: root)
        addRvmCloth(on: root)
        addRvmBase(on: root)
        addRvmShadow(on: root)
        polishSoftChrysalisMossCrestMaterials(on: root)
    }

    private static func addRvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChrysalisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRvmStems(on root: SCNNode) {
        if root.childNode(withName: "htRvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChrysalisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChrysalisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRvmBees(on root: SCNNode) {
        if root.childNode(withName: "htRvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChrysalisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRvmDew(on root: SCNNode) {
        if root.childNode(withName: "htRvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChrysalisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htRvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChrysalisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChrysalisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRvmStone(on root: SCNNode) {
        if root.childNode(withName: "htRvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChrysalisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htRvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChrysalisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htRvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChrysalisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRvmBase(on root: SCNNode) {
        if root.childNode(withName: "htRvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChrysalisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htRvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRvmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChrysalisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChrysalisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
