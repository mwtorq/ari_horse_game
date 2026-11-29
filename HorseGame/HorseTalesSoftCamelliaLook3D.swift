import SceneKit
import UIKit

/// Soft HT SoftCamellia accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCamelliaLook3D {

    static func applyAll(on root: SCNNode) {
        addScmBlooms(on: root)
        addScmStems(on: root)
        addScmLeaves(on: root)
        addScmBees(on: root)
        addScmDew(on: root)
        addScmGrass(on: root)
        addScmButterfly(on: root)
        addScmStone(on: root)
        addScmSoil(on: root)
        addScmCloth(on: root)
        addScmBase(on: root)
        addScmShadow(on: root)
        polishSoftCamelliaMaterials(on: root)
    }

    private static func addScmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCamelliaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScmStems(on root: SCNNode) {
        if root.childNode(withName: "htScmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCamelliaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCamelliaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScmBees(on root: SCNNode) {
        if root.childNode(withName: "htScmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCamelliaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScmDew(on root: SCNNode) {
        if root.childNode(withName: "htScmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCamelliaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScmGrass(on root: SCNNode) {
        if root.childNode(withName: "htScmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCamelliaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCamelliaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScmStone(on root: SCNNode) {
        if root.childNode(withName: "htScmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCamelliaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScmSoil(on root: SCNNode) {
        if root.childNode(withName: "htScmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCamelliaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScmCloth(on root: SCNNode) {
        if root.childNode(withName: "htScmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCamelliaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScmBase(on root: SCNNode) {
        if root.childNode(withName: "htScmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCamelliaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScmShadow(on root: SCNNode) {
        if root.childNode(withName: "htScmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCamelliaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCamelliaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
