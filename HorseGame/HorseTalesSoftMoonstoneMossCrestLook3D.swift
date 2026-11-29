import SceneKit
import UIKit

/// Soft HT SoftMoonstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoonstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKiaBlooms(on: root)
        addKiaStems(on: root)
        addKiaLeaves(on: root)
        addKiaBees(on: root)
        addKiaDew(on: root)
        addKiaGrass(on: root)
        addKiaButterfly(on: root)
        addKiaStone(on: root)
        addKiaSoil(on: root)
        addKiaCloth(on: root)
        addKiaBase(on: root)
        addKiaShadow(on: root)
        polishSoftMoonstoneMossCrestMaterials(on: root)
    }

    private static func addKiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoonstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiaStems(on root: SCNNode) {
        if root.childNode(withName: "htKiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoonstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoonstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKiaBees(on root: SCNNode) {
        if root.childNode(withName: "htKiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoonstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiaDew(on root: SCNNode) {
        if root.childNode(withName: "htKiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoonstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htKiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoonstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoonstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiaStone(on root: SCNNode) {
        if root.childNode(withName: "htKiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoonstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htKiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMoonstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htKiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMoonstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKiaBase(on root: SCNNode) {
        if root.childNode(withName: "htKiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMoonstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htKiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMoonstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoonstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
