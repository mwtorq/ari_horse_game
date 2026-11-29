import SceneKit
import UIKit

/// Soft HT SoftPadRaceQuiltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadRaceQuiltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMQBlooms(on: root)
        addGMQStems(on: root)
        addGMQLeaves(on: root)
        addGMQBees(on: root)
        addGMQDew(on: root)
        addGMQGrass(on: root)
        addGMQButterfly(on: root)
        addGMQStone(on: root)
        addGMQSoil(on: root)
        addGMQCloth(on: root)
        addGMQBase(on: root)
        addGMQShadow(on: root)
        polishSoftPadRaceQuiltMossCrestMaterials(on: root)
    }

    private static func addGMQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadRaceQuiltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMQStems(on root: SCNNode) {
        if root.childNode(withName: "htGMQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadRaceQuiltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadRaceQuiltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMQBees(on root: SCNNode) {
        if root.childNode(withName: "htGMQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadRaceQuiltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMQDew(on root: SCNNode) {
        if root.childNode(withName: "htGMQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadRaceQuiltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadRaceQuiltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadRaceQuiltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMQStone(on root: SCNNode) {
        if root.childNode(withName: "htGMQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadRaceQuiltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadRaceQuiltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadRaceQuiltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMQBase(on root: SCNNode) {
        if root.childNode(withName: "htGMQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadRaceQuiltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadRaceQuiltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadRaceQuiltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
