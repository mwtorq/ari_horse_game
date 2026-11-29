import SceneKit
import UIKit

/// Soft HT SoftClearIceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClearIceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKanBlooms(on: root)
        addKanStems(on: root)
        addKanLeaves(on: root)
        addKanBees(on: root)
        addKanDew(on: root)
        addKanGrass(on: root)
        addKanButterfly(on: root)
        addKanStone(on: root)
        addKanSoil(on: root)
        addKanCloth(on: root)
        addKanBase(on: root)
        addKanShadow(on: root)
        polishSoftClearIceMossCrestMaterials(on: root)
    }

    private static func addKanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClearIceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKanStems(on root: SCNNode) {
        if root.childNode(withName: "htKanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClearIceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClearIceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKanBees(on root: SCNNode) {
        if root.childNode(withName: "htKanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClearIceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKanDew(on root: SCNNode) {
        if root.childNode(withName: "htKanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClearIceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKanGrass(on root: SCNNode) {
        if root.childNode(withName: "htKanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClearIceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClearIceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKanStone(on root: SCNNode) {
        if root.childNode(withName: "htKanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClearIceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKanSoil(on root: SCNNode) {
        if root.childNode(withName: "htKanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClearIceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKanCloth(on root: SCNNode) {
        if root.childNode(withName: "htKanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClearIceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKanBase(on root: SCNNode) {
        if root.childNode(withName: "htKanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClearIceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKanShadow(on root: SCNNode) {
        if root.childNode(withName: "htKanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKanShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClearIceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClearIceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
