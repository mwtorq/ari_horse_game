import SceneKit
import UIKit

/// Soft HT SoftCowpea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowpeaLook3D {

    static func applyAll(on root: SCNNode) {
        addCwpBlooms(on: root)
        addCwpStems(on: root)
        addCwpLeaves(on: root)
        addCwpBees(on: root)
        addCwpDew(on: root)
        addCwpGrass(on: root)
        addCwpButterfly(on: root)
        addCwpStone(on: root)
        addCwpSoil(on: root)
        addCwpCloth(on: root)
        addCwpBase(on: root)
        addCwpShadow(on: root)
        polishSoftCowpeaMaterials(on: root)
    }

    private static func addCwpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowpeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwpStems(on root: SCNNode) {
        if root.childNode(withName: "htCwpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowpeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowpeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwpBees(on root: SCNNode) {
        if root.childNode(withName: "htCwpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowpeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwpDew(on root: SCNNode) {
        if root.childNode(withName: "htCwpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowpeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwpGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowpeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowpeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwpStone(on root: SCNNode) {
        if root.childNode(withName: "htCwpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowpeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwpSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCowpeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwpCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCowpeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwpBase(on root: SCNNode) {
        if root.childNode(withName: "htCwpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCowpeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwpShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCowpeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowpeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
