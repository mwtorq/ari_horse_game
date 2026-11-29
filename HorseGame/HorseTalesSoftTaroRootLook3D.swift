import SceneKit
import UIKit

/// Soft HT SoftTaroRoot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTaroRootLook3D {

    static func applyAll(on root: SCNNode) {
        addTrtBlooms(on: root)
        addTrtStems(on: root)
        addTrtLeaves(on: root)
        addTrtBees(on: root)
        addTrtDew(on: root)
        addTrtGrass(on: root)
        addTrtButterfly(on: root)
        addTrtStone(on: root)
        addTrtSoil(on: root)
        addTrtCloth(on: root)
        addTrtBase(on: root)
        addTrtShadow(on: root)
        polishSoftTaroRootMaterials(on: root)
    }

    private static func addTrtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTaroRootBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrtStems(on root: SCNNode) {
        if root.childNode(withName: "htTrtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTaroRootStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTaroRootLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrtBees(on root: SCNNode) {
        if root.childNode(withName: "htTrtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTaroRootBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrtDew(on root: SCNNode) {
        if root.childNode(withName: "htTrtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTaroRootDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrtGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTaroRootGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTaroRootButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrtStone(on root: SCNNode) {
        if root.childNode(withName: "htTrtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTaroRootStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrtSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroRootSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrtCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroRootCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrtBase(on root: SCNNode) {
        if root.childNode(withName: "htTrtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroRootBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrtShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroRootShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTaroRootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
