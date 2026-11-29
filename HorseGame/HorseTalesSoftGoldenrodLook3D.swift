import SceneKit
import UIKit

/// Soft HT SoftGoldenrod accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldenrodLook3D {

    static func applyAll(on root: SCNNode) {
        addGnrBlooms(on: root)
        addGnrStems(on: root)
        addGnrLeaves(on: root)
        addGnrBees(on: root)
        addGnrDew(on: root)
        addGnrGrass(on: root)
        addGnrButterfly(on: root)
        addGnrStone(on: root)
        addGnrSoil(on: root)
        addGnrCloth(on: root)
        addGnrBase(on: root)
        addGnrShadow(on: root)
        polishSoftGoldenrodMaterials(on: root)
    }

    private static func addGnrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGnrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldenrodBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnrStems(on root: SCNNode) {
        if root.childNode(withName: "htGnrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldenrodStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGnrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGnrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldenrodLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGnrBees(on root: SCNNode) {
        if root.childNode(withName: "htGnrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldenrodBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnrDew(on root: SCNNode) {
        if root.childNode(withName: "htGnrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldenrodDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGnrGrass(on root: SCNNode) {
        if root.childNode(withName: "htGnrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldenrodGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGnrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGnrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldenrodButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGnrStone(on root: SCNNode) {
        if root.childNode(withName: "htGnrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldenrodStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGnrSoil(on root: SCNNode) {
        if root.childNode(withName: "htGnrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnrCloth(on root: SCNNode) {
        if root.childNode(withName: "htGnrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnrBase(on root: SCNNode) {
        if root.childNode(withName: "htGnrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGnrShadow(on root: SCNNode) {
        if root.childNode(withName: "htGnrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGnrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGoldenrodShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldenrodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
