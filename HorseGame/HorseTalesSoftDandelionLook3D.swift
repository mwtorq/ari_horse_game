import SceneKit
import UIKit

/// Soft HT SoftDandelion accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDandelionLook3D {

    static func applyAll(on root: SCNNode) {
        addDndBlooms(on: root)
        addDndStems(on: root)
        addDndLeaves(on: root)
        addDndBees(on: root)
        addDndDew(on: root)
        addDndGrass(on: root)
        addDndButterfly(on: root)
        addDndStone(on: root)
        addDndSoil(on: root)
        addDndCloth(on: root)
        addDndBase(on: root)
        addDndShadow(on: root)
        polishSoftDandelionMaterials(on: root)
    }

    private static func addDndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDandelionBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDndStems(on root: SCNNode) {
        if root.childNode(withName: "htDndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDandelionStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDandelionLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDndBees(on root: SCNNode) {
        if root.childNode(withName: "htDndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDandelionBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDndDew(on root: SCNNode) {
        if root.childNode(withName: "htDndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDandelionDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDndGrass(on root: SCNNode) {
        if root.childNode(withName: "htDndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDandelionGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDandelionButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDndStone(on root: SCNNode) {
        if root.childNode(withName: "htDndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDandelionStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDndSoil(on root: SCNNode) {
        if root.childNode(withName: "htDndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDandelionSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDndCloth(on root: SCNNode) {
        if root.childNode(withName: "htDndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDandelionCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDndBase(on root: SCNNode) {
        if root.childNode(withName: "htDndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDandelionBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDndShadow(on root: SCNNode) {
        if root.childNode(withName: "htDndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDndShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDandelionShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDandelionMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
