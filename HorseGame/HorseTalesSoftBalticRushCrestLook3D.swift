import SceneKit
import UIKit

/// Soft HT SoftBalticRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBalticRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGggBlooms(on: root)
        addGggStems(on: root)
        addGggLeaves(on: root)
        addGggBees(on: root)
        addGggDew(on: root)
        addGggGrass(on: root)
        addGggButterfly(on: root)
        addGggStone(on: root)
        addGggSoil(on: root)
        addGggCloth(on: root)
        addGggBase(on: root)
        addGggShadow(on: root)
        polishSoftBalticRushCrestMaterials(on: root)
    }

    private static func addGggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBalticRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGggStems(on root: SCNNode) {
        if root.childNode(withName: "htGggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBalticRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBalticRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGggBees(on root: SCNNode) {
        if root.childNode(withName: "htGggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBalticRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGggDew(on root: SCNNode) {
        if root.childNode(withName: "htGggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBalticRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGggGrass(on root: SCNNode) {
        if root.childNode(withName: "htGggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBalticRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBalticRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGggStone(on root: SCNNode) {
        if root.childNode(withName: "htGggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBalticRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGggSoil(on root: SCNNode) {
        if root.childNode(withName: "htGggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalticRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGggCloth(on root: SCNNode) {
        if root.childNode(withName: "htGggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalticRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGggBase(on root: SCNNode) {
        if root.childNode(withName: "htGggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalticRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGggShadow(on root: SCNNode) {
        if root.childNode(withName: "htGggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGggShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalticRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBalticRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
