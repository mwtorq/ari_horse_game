import SceneKit
import UIKit

/// Soft HT SoftSmudgeLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmudgeLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSmuBlooms(on: root)
        addSmuStems(on: root)
        addSmuLeaves(on: root)
        addSmuBees(on: root)
        addSmuDew(on: root)
        addSmuGrass(on: root)
        addSmuButterfly(on: root)
        addSmuStone(on: root)
        addSmuSoil(on: root)
        addSmuCloth(on: root)
        addSmuBase(on: root)
        addSmuShadow(on: root)
        polishSoftSmudgeLichenCrestMaterials(on: root)
    }

    private static func addSmuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmudgeLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmuStems(on root: SCNNode) {
        if root.childNode(withName: "htSmuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmudgeLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmudgeLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmuBees(on root: SCNNode) {
        if root.childNode(withName: "htSmuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmudgeLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmuDew(on root: SCNNode) {
        if root.childNode(withName: "htSmuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmudgeLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmudgeLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmudgeLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmuStone(on root: SCNNode) {
        if root.childNode(withName: "htSmuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmudgeLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmudgeLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmudgeLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmuBase(on root: SCNNode) {
        if root.childNode(withName: "htSmuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmudgeLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmudgeLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmudgeLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
