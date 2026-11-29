import SceneKit
import UIKit

/// Soft HT SoftLadybugHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadybugHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGWBlooms(on: root)
        addBGWStems(on: root)
        addBGWLeaves(on: root)
        addBGWBees(on: root)
        addBGWDew(on: root)
        addBGWGrass(on: root)
        addBGWButterfly(on: root)
        addBGWStone(on: root)
        addBGWSoil(on: root)
        addBGWCloth(on: root)
        addBGWBase(on: root)
        addBGWShadow(on: root)
        polishSoftLadybugHouseMossCrestMaterials(on: root)
    }

    private static func addBGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadybugHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGWStems(on root: SCNNode) {
        if root.childNode(withName: "htBGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadybugHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadybugHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGWBees(on root: SCNNode) {
        if root.childNode(withName: "htBGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadybugHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGWDew(on root: SCNNode) {
        if root.childNode(withName: "htBGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadybugHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadybugHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadybugHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGWStone(on root: SCNNode) {
        if root.childNode(withName: "htBGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadybugHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLadybugHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLadybugHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGWBase(on root: SCNNode) {
        if root.childNode(withName: "htBGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLadybugHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLadybugHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadybugHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
