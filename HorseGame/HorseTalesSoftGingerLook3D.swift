import SceneKit
import UIKit

/// Soft HT SoftGinger accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGingerLook3D {

    static func applyAll(on root: SCNNode) {
        addGinBlooms(on: root)
        addGinStems(on: root)
        addGinLeaves(on: root)
        addGinBees(on: root)
        addGinDew(on: root)
        addGinGrass(on: root)
        addGinButterfly(on: root)
        addGinStone(on: root)
        addGinSoil(on: root)
        addGinCloth(on: root)
        addGinBase(on: root)
        addGinShadow(on: root)
        polishSoftGingerMaterials(on: root)
    }

    private static func addGinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGingerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGinStems(on root: SCNNode) {
        if root.childNode(withName: "htGinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGingerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGingerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGinBees(on root: SCNNode) {
        if root.childNode(withName: "htGinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGingerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGinDew(on root: SCNNode) {
        if root.childNode(withName: "htGinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGingerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGinGrass(on root: SCNNode) {
        if root.childNode(withName: "htGinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGingerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGingerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGinStone(on root: SCNNode) {
        if root.childNode(withName: "htGinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGingerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGinSoil(on root: SCNNode) {
        if root.childNode(withName: "htGinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGingerSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGinCloth(on root: SCNNode) {
        if root.childNode(withName: "htGinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGingerCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGinBase(on root: SCNNode) {
        if root.childNode(withName: "htGinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGingerBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGinShadow(on root: SCNNode) {
        if root.childNode(withName: "htGinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGinShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGingerShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGingerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
