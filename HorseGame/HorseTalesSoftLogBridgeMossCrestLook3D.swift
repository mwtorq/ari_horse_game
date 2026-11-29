import SceneKit
import UIKit

/// Soft HT SoftLogBridgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLogBridgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbnBlooms(on: root)
        addBbnStems(on: root)
        addBbnLeaves(on: root)
        addBbnBees(on: root)
        addBbnDew(on: root)
        addBbnGrass(on: root)
        addBbnButterfly(on: root)
        addBbnStone(on: root)
        addBbnSoil(on: root)
        addBbnCloth(on: root)
        addBbnBase(on: root)
        addBbnShadow(on: root)
        polishSoftLogBridgeMossCrestMaterials(on: root)
    }

    private static func addBbnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLogBridgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbnStems(on root: SCNNode) {
        if root.childNode(withName: "htBbnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLogBridgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLogBridgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbnBees(on root: SCNNode) {
        if root.childNode(withName: "htBbnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLogBridgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbnDew(on root: SCNNode) {
        if root.childNode(withName: "htBbnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLogBridgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbnGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLogBridgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLogBridgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbnStone(on root: SCNNode) {
        if root.childNode(withName: "htBbnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLogBridgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbnSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLogBridgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbnCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLogBridgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbnBase(on root: SCNNode) {
        if root.childNode(withName: "htBbnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLogBridgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbnShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLogBridgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLogBridgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
