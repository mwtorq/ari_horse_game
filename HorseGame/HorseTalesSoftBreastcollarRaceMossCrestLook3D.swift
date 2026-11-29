import SceneKit
import UIKit

/// Soft HT SoftBreastcollarRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreastcollarRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMMBlooms(on: root)
        addGMMStems(on: root)
        addGMMLeaves(on: root)
        addGMMBees(on: root)
        addGMMDew(on: root)
        addGMMGrass(on: root)
        addGMMButterfly(on: root)
        addGMMStone(on: root)
        addGMMSoil(on: root)
        addGMMCloth(on: root)
        addGMMBase(on: root)
        addGMMShadow(on: root)
        polishSoftBreastcollarRaceMossCrestMaterials(on: root)
    }

    private static func addGMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreastcollarRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMMStems(on root: SCNNode) {
        if root.childNode(withName: "htGMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreastcollarRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreastcollarRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMMBees(on root: SCNNode) {
        if root.childNode(withName: "htGMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreastcollarRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMMDew(on root: SCNNode) {
        if root.childNode(withName: "htGMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreastcollarRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreastcollarRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreastcollarRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMMStone(on root: SCNNode) {
        if root.childNode(withName: "htGMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreastcollarRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastcollarRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastcollarRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMMBase(on root: SCNNode) {
        if root.childNode(withName: "htGMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastcollarRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastcollarRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreastcollarRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
