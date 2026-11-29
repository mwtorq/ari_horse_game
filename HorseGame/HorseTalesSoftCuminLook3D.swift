import SceneKit
import UIKit

/// Soft HT SoftCumin accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuminLook3D {

    static func applyAll(on root: SCNNode) {
        addCumBlooms(on: root)
        addCumStems(on: root)
        addCumLeaves(on: root)
        addCumBees(on: root)
        addCumDew(on: root)
        addCumGrass(on: root)
        addCumButterfly(on: root)
        addCumStone(on: root)
        addCumSoil(on: root)
        addCumCloth(on: root)
        addCumBase(on: root)
        addCumShadow(on: root)
        polishSoftCuminMaterials(on: root)
    }

    private static func addCumBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCumBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuminBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCumStems(on root: SCNNode) {
        if root.childNode(withName: "htCumStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuminStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCumLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCumLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuminLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCumBees(on root: SCNNode) {
        if root.childNode(withName: "htCumBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuminBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCumDew(on root: SCNNode) {
        if root.childNode(withName: "htCumDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuminDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCumGrass(on root: SCNNode) {
        if root.childNode(withName: "htCumGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuminGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCumButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCumButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuminButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCumStone(on root: SCNNode) {
        if root.childNode(withName: "htCumStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuminStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCumSoil(on root: SCNNode) {
        if root.childNode(withName: "htCumSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCumCloth(on root: SCNNode) {
        if root.childNode(withName: "htCumCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCumBase(on root: SCNNode) {
        if root.childNode(withName: "htCumBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCumShadow(on root: SCNNode) {
        if root.childNode(withName: "htCumShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCumShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuminShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuminMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
