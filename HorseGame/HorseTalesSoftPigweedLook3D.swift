import SceneKit
import UIKit

/// Soft HT SoftPigweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigweedLook3D {

    static func applyAll(on root: SCNNode) {
        addPgwBlooms(on: root)
        addPgwStems(on: root)
        addPgwLeaves(on: root)
        addPgwBees(on: root)
        addPgwDew(on: root)
        addPgwGrass(on: root)
        addPgwButterfly(on: root)
        addPgwStone(on: root)
        addPgwSoil(on: root)
        addPgwCloth(on: root)
        addPgwBase(on: root)
        addPgwShadow(on: root)
        polishSoftPigweedMaterials(on: root)
    }

    private static func addPgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgwStems(on root: SCNNode) {
        if root.childNode(withName: "htPgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPgwBees(on root: SCNNode) {
        if root.childNode(withName: "htPgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgwDew(on root: SCNNode) {
        if root.childNode(withName: "htPgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htPgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgwStone(on root: SCNNode) {
        if root.childNode(withName: "htPgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htPgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPigweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htPgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPigweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgwBase(on root: SCNNode) {
        if root.childNode(withName: "htPgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPigweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htPgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPigweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
