import SceneKit
import UIKit

/// Soft HT SoftMace accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaceLook3D {

    static func applyAll(on root: SCNNode) {
        addMacBlooms(on: root)
        addMacStems(on: root)
        addMacLeaves(on: root)
        addMacBees(on: root)
        addMacDew(on: root)
        addMacGrass(on: root)
        addMacButterfly(on: root)
        addMacStone(on: root)
        addMacSoil(on: root)
        addMacCloth(on: root)
        addMacBase(on: root)
        addMacShadow(on: root)
        polishSoftMaceMaterials(on: root)
    }

    private static func addMacBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMacBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaceBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMacStems(on root: SCNNode) {
        if root.childNode(withName: "htMacStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaceStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMacLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMacLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaceLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMacBees(on root: SCNNode) {
        if root.childNode(withName: "htMacBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaceBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMacDew(on root: SCNNode) {
        if root.childNode(withName: "htMacDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaceDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMacGrass(on root: SCNNode) {
        if root.childNode(withName: "htMacGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaceGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMacButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMacButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaceButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMacStone(on root: SCNNode) {
        if root.childNode(withName: "htMacStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaceStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMacSoil(on root: SCNNode) {
        if root.childNode(withName: "htMacSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaceSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMacCloth(on root: SCNNode) {
        if root.childNode(withName: "htMacCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaceCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMacBase(on root: SCNNode) {
        if root.childNode(withName: "htMacBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaceBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMacShadow(on root: SCNNode) {
        if root.childNode(withName: "htMacShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMacShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMaceShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
