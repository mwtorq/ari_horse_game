import SceneKit
import UIKit

/// Soft HT SoftGayfeather accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGayfeatherLook3D {

    static func applyAll(on root: SCNNode) {
        addGayBlooms(on: root)
        addGayStems(on: root)
        addGayLeaves(on: root)
        addGayBees(on: root)
        addGayDew(on: root)
        addGayGrass(on: root)
        addGayButterfly(on: root)
        addGayStone(on: root)
        addGaySoil(on: root)
        addGayCloth(on: root)
        addGayBase(on: root)
        addGayShadow(on: root)
        polishSoftGayfeatherMaterials(on: root)
    }

    private static func addGayBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGayBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGayfeatherBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGayStems(on root: SCNNode) {
        if root.childNode(withName: "htGayStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGayfeatherStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGayLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGayLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGayfeatherLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGayBees(on root: SCNNode) {
        if root.childNode(withName: "htGayBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGayfeatherBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGayDew(on root: SCNNode) {
        if root.childNode(withName: "htGayDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGayfeatherDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGayGrass(on root: SCNNode) {
        if root.childNode(withName: "htGayGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGayfeatherGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGayButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGayButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGayfeatherButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGayStone(on root: SCNNode) {
        if root.childNode(withName: "htGayStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGayfeatherStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaySoil(on root: SCNNode) {
        if root.childNode(withName: "htGaySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGayfeatherSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGayCloth(on root: SCNNode) {
        if root.childNode(withName: "htGayCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGayfeatherCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGayBase(on root: SCNNode) {
        if root.childNode(withName: "htGayBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGayfeatherBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGayShadow(on root: SCNNode) {
        if root.childNode(withName: "htGayShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGayShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGayfeatherShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGayfeatherMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
