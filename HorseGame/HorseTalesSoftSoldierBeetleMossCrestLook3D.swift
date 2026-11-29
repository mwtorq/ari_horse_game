import SceneKit
import UIKit

/// Soft HT SoftSoldierBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoldierBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTbpBlooms(on: root)
        addTbpStems(on: root)
        addTbpLeaves(on: root)
        addTbpBees(on: root)
        addTbpDew(on: root)
        addTbpGrass(on: root)
        addTbpButterfly(on: root)
        addTbpStone(on: root)
        addTbpSoil(on: root)
        addTbpCloth(on: root)
        addTbpBase(on: root)
        addTbpShadow(on: root)
        polishSoftSoldierBeetleMossCrestMaterials(on: root)
    }

    private static func addTbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoldierBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbpStems(on root: SCNNode) {
        if root.childNode(withName: "htTbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoldierBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoldierBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTbpBees(on root: SCNNode) {
        if root.childNode(withName: "htTbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoldierBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbpDew(on root: SCNNode) {
        if root.childNode(withName: "htTbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoldierBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htTbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoldierBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoldierBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbpStone(on root: SCNNode) {
        if root.childNode(withName: "htTbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoldierBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htTbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoldierBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htTbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoldierBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbpBase(on root: SCNNode) {
        if root.childNode(withName: "htTbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoldierBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htTbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbpShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoldierBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoldierBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
