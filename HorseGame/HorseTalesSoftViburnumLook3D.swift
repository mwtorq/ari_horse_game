import SceneKit
import UIKit

/// Soft HT SoftViburnum accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViburnumLook3D {

    static func applyAll(on root: SCNNode) {
        addSvbBlooms(on: root)
        addSvbStems(on: root)
        addSvbLeaves(on: root)
        addSvbBees(on: root)
        addSvbDew(on: root)
        addSvbGrass(on: root)
        addSvbButterfly(on: root)
        addSvbStone(on: root)
        addSvbSoil(on: root)
        addSvbCloth(on: root)
        addSvbBase(on: root)
        addSvbShadow(on: root)
        polishSoftViburnumMaterials(on: root)
    }

    private static func addSvbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softViburnumBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvbStems(on root: SCNNode) {
        if root.childNode(withName: "htSvbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softViburnumStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softViburnumLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvbBees(on root: SCNNode) {
        if root.childNode(withName: "htSvbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softViburnumBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvbDew(on root: SCNNode) {
        if root.childNode(withName: "htSvbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softViburnumDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softViburnumGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softViburnumButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvbStone(on root: SCNNode) {
        if root.childNode(withName: "htSvbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softViburnumStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViburnumSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViburnumCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvbBase(on root: SCNNode) {
        if root.childNode(withName: "htSvbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViburnumBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softViburnumShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViburnumMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
