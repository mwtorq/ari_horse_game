import SceneKit
import UIKit

/// Soft HT SoftFishingPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFishingPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBmxBlooms(on: root)
        addBmxStems(on: root)
        addBmxLeaves(on: root)
        addBmxBees(on: root)
        addBmxDew(on: root)
        addBmxGrass(on: root)
        addBmxButterfly(on: root)
        addBmxStone(on: root)
        addBmxSoil(on: root)
        addBmxCloth(on: root)
        addBmxBase(on: root)
        addBmxShadow(on: root)
        polishSoftFishingPoleMossCrestMaterials(on: root)
    }

    private static func addBmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFishingPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmxStems(on root: SCNNode) {
        if root.childNode(withName: "htBmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFishingPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFishingPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBmxBees(on root: SCNNode) {
        if root.childNode(withName: "htBmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFishingPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmxDew(on root: SCNNode) {
        if root.childNode(withName: "htBmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFishingPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFishingPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFishingPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmxStone(on root: SCNNode) {
        if root.childNode(withName: "htBmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFishingPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFishingPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFishingPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmxBase(on root: SCNNode) {
        if root.childNode(withName: "htBmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFishingPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmxShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFishingPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFishingPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
