import SceneKit
import UIKit

/// Soft HT HollyhockTower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHollyhockTowerLook3D {

    static func applyAll(on root: SCNNode) {
        addHollyBlooms(on: root)
        addHollyStems(on: root)
        addHollyLeaves(on: root)
        addHollyBees(on: root)
        addHollyDew(on: root)
        addHollyGrass(on: root)
        addHollyButterfly(on: root)
        addHollyStone(on: root)
        addHollySoil(on: root)
        addHollyCloth(on: root)
        addHollyBase(on: root)
        addHollyShadow(on: root)
        polishHollyhockTowerMaterials(on: root)
    }

    private static func addHollyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHollyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.hollyhockTowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.2, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHollyStems(on root: SCNNode) {
        if root.childNode(withName: "htHollyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.hollyhockTowerStem(index: i)
            s.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.1, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHollyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHollyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.hollyhockTowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.08, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHollyBees(on root: SCNNode) {
        if root.childNode(withName: "htHollyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.hollyhockTowerBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.35, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHollyDew(on root: SCNNode) {
        if root.childNode(withName: "htHollyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.hollyhockTowerDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.18, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHollyGrass(on root: SCNNode) {
        if root.childNode(withName: "htHollyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.hollyhockTowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.1, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHollyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHollyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.hollyhockTowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.4, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHollyStone(on root: SCNNode) {
        if root.childNode(withName: "htHollyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.hollyhockTowerStone(index: i)
            s.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHollySoil(on root: SCNNode) {
        if root.childNode(withName: "htHollySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.hollyhockTowerSoil()
        s.position = SCNVector3(p.x + -0.35, 0.03, p.z + 0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addHollyCloth(on root: SCNNode) {
        if root.childNode(withName: "htHollyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.hollyhockTowerCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHollyBase(on root: SCNNode) {
        if root.childNode(withName: "htHollyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.hollyhockTowerBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHollyShadow(on root: SCNNode) {
        if root.childNode(withName: "htHollyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHollyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.hollyhockTowerShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHollyhockTowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
