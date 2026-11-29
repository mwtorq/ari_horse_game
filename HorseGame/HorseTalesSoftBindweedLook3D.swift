import SceneKit
import UIKit

/// Soft HT SoftBindweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBindweedLook3D {

    static func applyAll(on root: SCNNode) {
        addBdwBlooms(on: root)
        addBdwStems(on: root)
        addBdwLeaves(on: root)
        addBdwBees(on: root)
        addBdwDew(on: root)
        addBdwGrass(on: root)
        addBdwButterfly(on: root)
        addBdwStone(on: root)
        addBdwSoil(on: root)
        addBdwCloth(on: root)
        addBdwBase(on: root)
        addBdwShadow(on: root)
        polishSoftBindweedMaterials(on: root)
    }

    private static func addBdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBindweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdwStems(on root: SCNNode) {
        if root.childNode(withName: "htBdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBindweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBindweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBdwBees(on root: SCNNode) {
        if root.childNode(withName: "htBdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBindweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdwDew(on root: SCNNode) {
        if root.childNode(withName: "htBdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBindweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBindweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBindweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdwStone(on root: SCNNode) {
        if root.childNode(withName: "htBdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBindweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdwBase(on root: SCNNode) {
        if root.childNode(withName: "htBdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBindweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
