import SceneKit
import UIKit

/// Soft HT SoftSugarPea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarPeaLook3D {

    static func applyAll(on root: SCNNode) {
        addSgpBlooms(on: root)
        addSgpStems(on: root)
        addSgpLeaves(on: root)
        addSgpBees(on: root)
        addSgpDew(on: root)
        addSgpGrass(on: root)
        addSgpButterfly(on: root)
        addSgpStone(on: root)
        addSgpSoil(on: root)
        addSgpCloth(on: root)
        addSgpBase(on: root)
        addSgpShadow(on: root)
        polishSoftSugarPeaMaterials(on: root)
    }

    private static func addSgpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarPeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgpStems(on root: SCNNode) {
        if root.childNode(withName: "htSgpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarPeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarPeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgpBees(on root: SCNNode) {
        if root.childNode(withName: "htSgpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarPeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgpDew(on root: SCNNode) {
        if root.childNode(withName: "htSgpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarPeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarPeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarPeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgpStone(on root: SCNNode) {
        if root.childNode(withName: "htSgpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarPeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarPeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarPeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgpBase(on root: SCNNode) {
        if root.childNode(withName: "htSgpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarPeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSugarPeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarPeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
