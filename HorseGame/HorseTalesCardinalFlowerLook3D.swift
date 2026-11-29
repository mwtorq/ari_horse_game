import SceneKit
import UIKit

/// Soft HT CardinalFlower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCardinalFlowerLook3D {

    static func applyAll(on root: SCNNode) {
        addCflBlooms(on: root)
        addCflStems(on: root)
        addCflLeaves(on: root)
        addCflBees(on: root)
        addCflDew(on: root)
        addCflGrass(on: root)
        addCflButterfly(on: root)
        addCflStone(on: root)
        addCflSoil(on: root)
        addCflCloth(on: root)
        addCflBase(on: root)
        addCflShadow(on: root)
        polishCardinalFlowerMaterials(on: root)
    }

    private static func addCflBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCflBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.cardinalFlowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.22, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCflStems(on root: SCNNode) {
        if root.childNode(withName: "htCflStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.cardinalFlowerStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.11, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCflLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCflLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.cardinalFlowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.25, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCflBees(on root: SCNNode) {
        if root.childNode(withName: "htCflBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.cardinalFlowerBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.32, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCflDew(on root: SCNNode) {
        if root.childNode(withName: "htCflDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.cardinalFlowerDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.12, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCflGrass(on root: SCNNode) {
        if root.childNode(withName: "htCflGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.cardinalFlowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.24, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCflButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCflButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.cardinalFlowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.38, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCflStone(on root: SCNNode) {
        if root.childNode(withName: "htCflStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.cardinalFlowerStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCflSoil(on root: SCNNode) {
        if root.childNode(withName: "htCflSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.cardinalFlowerSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCflCloth(on root: SCNNode) {
        if root.childNode(withName: "htCflCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.cardinalFlowerCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCflBase(on root: SCNNode) {
        if root.childNode(withName: "htCflBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.cardinalFlowerBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCflShadow(on root: SCNNode) {
        if root.childNode(withName: "htCflShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCflShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.cardinalFlowerShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCardinalFlowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
