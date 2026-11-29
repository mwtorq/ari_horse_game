import SceneKit
import UIKit

/// Soft HT MilkweedPod accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMilkweedPodLook3D {

    static func applyAll(on root: SCNNode) {
        addMkpBlooms(on: root)
        addMkpStems(on: root)
        addMkpLeaves(on: root)
        addMkpBees(on: root)
        addMkpDew(on: root)
        addMkpGrass(on: root)
        addMkpButterfly(on: root)
        addMkpStone(on: root)
        addMkpSoil(on: root)
        addMkpCloth(on: root)
        addMkpBase(on: root)
        addMkpShadow(on: root)
        polishMilkweedPodMaterials(on: root)
    }

    private static func addMkpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMkpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.milkweedPodBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.18, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkpStems(on root: SCNNode) {
        if root.childNode(withName: "htMkpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.milkweedPodStem(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.09, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMkpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.milkweedPodLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.21, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMkpBees(on root: SCNNode) {
        if root.childNode(withName: "htMkpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.milkweedPodBee(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i) * 0.12, 0.28, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkpDew(on root: SCNNode) {
        if root.childNode(withName: "htMkpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.milkweedPodDew(index: i)
            d.position = SCNVector3(p.x + -0.35 + Float(i) * 0.08, 0.1, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMkpGrass(on root: SCNNode) {
        if root.childNode(withName: "htMkpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.milkweedPodGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.2, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMkpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMkpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.milkweedPodButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.34, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMkpStone(on root: SCNNode) {
        if root.childNode(withName: "htMkpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.milkweedPodStone(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMkpSoil(on root: SCNNode) {
        if root.childNode(withName: "htMkpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.milkweedPodSoil()
        so.position = SCNVector3(p.x + -0.25, 0.03, p.z + 0.55)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMkpCloth(on root: SCNNode) {
        if root.childNode(withName: "htMkpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.milkweedPodCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMkpBase(on root: SCNNode) {
        if root.childNode(withName: "htMkpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.milkweedPodBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMkpShadow(on root: SCNNode) {
        if root.childNode(withName: "htMkpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMkpShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.milkweedPodShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMilkweedPodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
