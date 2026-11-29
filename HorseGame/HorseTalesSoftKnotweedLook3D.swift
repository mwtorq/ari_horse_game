import SceneKit
import UIKit

/// Soft HT SoftKnotweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnotweedLook3D {

    static func applyAll(on root: SCNNode) {
        addKnwBlooms(on: root)
        addKnwStems(on: root)
        addKnwLeaves(on: root)
        addKnwBees(on: root)
        addKnwDew(on: root)
        addKnwGrass(on: root)
        addKnwButterfly(on: root)
        addKnwStone(on: root)
        addKnwSoil(on: root)
        addKnwCloth(on: root)
        addKnwBase(on: root)
        addKnwShadow(on: root)
        polishSoftKnotweedMaterials(on: root)
    }

    private static func addKnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnotweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnwStems(on root: SCNNode) {
        if root.childNode(withName: "htKnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnotweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnotweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKnwBees(on root: SCNNode) {
        if root.childNode(withName: "htKnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnotweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnwDew(on root: SCNNode) {
        if root.childNode(withName: "htKnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnotweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnotweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnotweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKnwStone(on root: SCNNode) {
        if root.childNode(withName: "htKnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnotweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKnotweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKnotweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnwBase(on root: SCNNode) {
        if root.childNode(withName: "htKnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKnotweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKnwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKnotweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnotweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
