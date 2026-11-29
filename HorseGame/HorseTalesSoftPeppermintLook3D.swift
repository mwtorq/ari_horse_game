import SceneKit
import UIKit

/// Soft HT SoftPeppermint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppermintLook3D {

    static func applyAll(on root: SCNNode) {
        addPpmBlooms(on: root)
        addPpmStems(on: root)
        addPpmLeaves(on: root)
        addPpmBees(on: root)
        addPpmDew(on: root)
        addPpmGrass(on: root)
        addPpmButterfly(on: root)
        addPpmStone(on: root)
        addPpmSoil(on: root)
        addPpmCloth(on: root)
        addPpmBase(on: root)
        addPpmShadow(on: root)
        polishSoftPeppermintMaterials(on: root)
    }

    private static func addPpmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppermintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpmStems(on root: SCNNode) {
        if root.childNode(withName: "htPpmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppermintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppermintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpmBees(on root: SCNNode) {
        if root.childNode(withName: "htPpmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppermintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpmDew(on root: SCNNode) {
        if root.childNode(withName: "htPpmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppermintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpmGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppermintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppermintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpmStone(on root: SCNNode) {
        if root.childNode(withName: "htPpmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppermintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpmSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpmCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpmBase(on root: SCNNode) {
        if root.childNode(withName: "htPpmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpmShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppermintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
