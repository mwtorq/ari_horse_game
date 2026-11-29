import SceneKit
import UIKit

/// Soft HT SoftSaltmarshRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltmarshRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHggBlooms(on: root)
        addHggStems(on: root)
        addHggLeaves(on: root)
        addHggBees(on: root)
        addHggDew(on: root)
        addHggGrass(on: root)
        addHggButterfly(on: root)
        addHggStone(on: root)
        addHggSoil(on: root)
        addHggCloth(on: root)
        addHggBase(on: root)
        addHggShadow(on: root)
        polishSoftSaltmarshRushCrestMaterials(on: root)
    }

    private static func addHggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltmarshRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHggStems(on root: SCNNode) {
        if root.childNode(withName: "htHggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltmarshRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltmarshRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHggBees(on root: SCNNode) {
        if root.childNode(withName: "htHggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltmarshRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHggDew(on root: SCNNode) {
        if root.childNode(withName: "htHggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltmarshRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHggGrass(on root: SCNNode) {
        if root.childNode(withName: "htHggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltmarshRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltmarshRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHggStone(on root: SCNNode) {
        if root.childNode(withName: "htHggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltmarshRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHggSoil(on root: SCNNode) {
        if root.childNode(withName: "htHggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHggCloth(on root: SCNNode) {
        if root.childNode(withName: "htHggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHggBase(on root: SCNNode) {
        if root.childNode(withName: "htHggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHggShadow(on root: SCNNode) {
        if root.childNode(withName: "htHggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHggShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltmarshRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
