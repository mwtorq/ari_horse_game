import SceneKit
import UIKit

/// Soft HT SoftCupFungusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupFungusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLuuBlooms(on: root)
        addLuuStems(on: root)
        addLuuLeaves(on: root)
        addLuuBees(on: root)
        addLuuDew(on: root)
        addLuuGrass(on: root)
        addLuuButterfly(on: root)
        addLuuStone(on: root)
        addLuuSoil(on: root)
        addLuuCloth(on: root)
        addLuuBase(on: root)
        addLuuShadow(on: root)
        polishSoftCupFungusCrestMaterials(on: root)
    }

    private static func addLuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupFungusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLuuStems(on root: SCNNode) {
        if root.childNode(withName: "htLuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupFungusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupFungusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLuuBees(on root: SCNNode) {
        if root.childNode(withName: "htLuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupFungusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLuuDew(on root: SCNNode) {
        if root.childNode(withName: "htLuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupFungusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htLuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupFungusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupFungusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLuuStone(on root: SCNNode) {
        if root.childNode(withName: "htLuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupFungusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htLuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupFungusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htLuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupFungusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLuuBase(on root: SCNNode) {
        if root.childNode(withName: "htLuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupFungusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htLuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupFungusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupFungusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
