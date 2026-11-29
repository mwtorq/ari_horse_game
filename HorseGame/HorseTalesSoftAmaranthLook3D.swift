import SceneKit
import UIKit

/// Soft HT SoftAmaranth accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmaranthLook3D {

    static func applyAll(on root: SCNNode) {
        addSamBlooms(on: root)
        addSamStems(on: root)
        addSamLeaves(on: root)
        addSamBees(on: root)
        addSamDew(on: root)
        addSamGrass(on: root)
        addSamButterfly(on: root)
        addSamStone(on: root)
        addSamSoil(on: root)
        addSamCloth(on: root)
        addSamBase(on: root)
        addSamShadow(on: root)
        polishSoftAmaranthMaterials(on: root)
    }

    private static func addSamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmaranthBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSamStems(on root: SCNNode) {
        if root.childNode(withName: "htSamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmaranthStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmaranthLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSamBees(on root: SCNNode) {
        if root.childNode(withName: "htSamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmaranthBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSamDew(on root: SCNNode) {
        if root.childNode(withName: "htSamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmaranthDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSamGrass(on root: SCNNode) {
        if root.childNode(withName: "htSamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmaranthGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmaranthButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSamStone(on root: SCNNode) {
        if root.childNode(withName: "htSamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmaranthStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSamSoil(on root: SCNNode) {
        if root.childNode(withName: "htSamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSamCloth(on root: SCNNode) {
        if root.childNode(withName: "htSamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSamBase(on root: SCNNode) {
        if root.childNode(withName: "htSamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSamShadow(on root: SCNNode) {
        if root.childNode(withName: "htSamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSamShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAmaranthShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmaranthMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
