import SceneKit
import UIKit

/// Soft HT SoftFennel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFennelLook3D {

    static func applyAll(on root: SCNNode) {
        addSfnBlooms(on: root)
        addSfnStems(on: root)
        addSfnLeaves(on: root)
        addSfnBees(on: root)
        addSfnDew(on: root)
        addSfnGrass(on: root)
        addSfnButterfly(on: root)
        addSfnStone(on: root)
        addSfnSoil(on: root)
        addSfnCloth(on: root)
        addSfnBase(on: root)
        addSfnShadow(on: root)
        polishSoftFennelMaterials(on: root)
    }

    private static func addSfnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFennelBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfnStems(on root: SCNNode) {
        if root.childNode(withName: "htSfnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFennelStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFennelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfnBees(on root: SCNNode) {
        if root.childNode(withName: "htSfnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFennelBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfnDew(on root: SCNNode) {
        if root.childNode(withName: "htSfnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFennelDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFennelGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFennelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfnStone(on root: SCNNode) {
        if root.childNode(withName: "htSfnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFennelStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfnBase(on root: SCNNode) {
        if root.childNode(withName: "htSfnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFennelShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFennelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
