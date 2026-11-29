import SceneKit
import UIKit

/// Soft HT SoftSafetyIronRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyIronRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMZBlooms(on: root)
        addGMZStems(on: root)
        addGMZLeaves(on: root)
        addGMZBees(on: root)
        addGMZDew(on: root)
        addGMZGrass(on: root)
        addGMZButterfly(on: root)
        addGMZStone(on: root)
        addGMZSoil(on: root)
        addGMZCloth(on: root)
        addGMZBase(on: root)
        addGMZShadow(on: root)
        polishSoftSafetyIronRaceMossCrestMaterials(on: root)
    }

    private static func addGMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyIronRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMZStems(on root: SCNNode) {
        if root.childNode(withName: "htGMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyIronRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyIronRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMZBees(on root: SCNNode) {
        if root.childNode(withName: "htGMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyIronRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMZDew(on root: SCNNode) {
        if root.childNode(withName: "htGMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyIronRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyIronRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyIronRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMZStone(on root: SCNNode) {
        if root.childNode(withName: "htGMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyIronRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyIronRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyIronRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMZBase(on root: SCNNode) {
        if root.childNode(withName: "htGMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyIronRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSafetyIronRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyIronRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
