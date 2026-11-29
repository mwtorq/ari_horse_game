import SceneKit
import UIKit

/// Soft HT SoftChickpea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickpeaLook3D {

    static func applyAll(on root: SCNNode) {
        addScpBlooms(on: root)
        addScpStems(on: root)
        addScpLeaves(on: root)
        addScpBees(on: root)
        addScpDew(on: root)
        addScpGrass(on: root)
        addScpButterfly(on: root)
        addScpStone(on: root)
        addScpSoil(on: root)
        addScpCloth(on: root)
        addScpBase(on: root)
        addScpShadow(on: root)
        polishSoftChickpeaMaterials(on: root)
    }

    private static func addScpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickpeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScpStems(on root: SCNNode) {
        if root.childNode(withName: "htScpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickpeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickpeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScpBees(on root: SCNNode) {
        if root.childNode(withName: "htScpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickpeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScpDew(on root: SCNNode) {
        if root.childNode(withName: "htScpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickpeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScpGrass(on root: SCNNode) {
        if root.childNode(withName: "htScpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickpeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickpeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScpStone(on root: SCNNode) {
        if root.childNode(withName: "htScpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickpeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScpSoil(on root: SCNNode) {
        if root.childNode(withName: "htScpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickpeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScpCloth(on root: SCNNode) {
        if root.childNode(withName: "htScpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickpeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScpBase(on root: SCNNode) {
        if root.childNode(withName: "htScpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickpeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScpShadow(on root: SCNNode) {
        if root.childNode(withName: "htScpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChickpeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickpeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
