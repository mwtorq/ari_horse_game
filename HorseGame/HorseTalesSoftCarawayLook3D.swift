import SceneKit
import UIKit

/// Soft HT SoftCaraway accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarawayLook3D {

    static func applyAll(on root: SCNNode) {
        addScwBlooms(on: root)
        addScwStems(on: root)
        addScwLeaves(on: root)
        addScwBees(on: root)
        addScwDew(on: root)
        addScwGrass(on: root)
        addScwButterfly(on: root)
        addScwStone(on: root)
        addScwSoil(on: root)
        addScwCloth(on: root)
        addScwBase(on: root)
        addScwShadow(on: root)
        polishSoftCarawayMaterials(on: root)
    }

    private static func addScwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarawayBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScwStems(on root: SCNNode) {
        if root.childNode(withName: "htScwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarawayStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarawayLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScwBees(on root: SCNNode) {
        if root.childNode(withName: "htScwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarawayBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScwDew(on root: SCNNode) {
        if root.childNode(withName: "htScwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarawayDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScwGrass(on root: SCNNode) {
        if root.childNode(withName: "htScwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarawayGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarawayButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScwStone(on root: SCNNode) {
        if root.childNode(withName: "htScwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarawayStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScwSoil(on root: SCNNode) {
        if root.childNode(withName: "htScwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawaySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScwCloth(on root: SCNNode) {
        if root.childNode(withName: "htScwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawayCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScwBase(on root: SCNNode) {
        if root.childNode(withName: "htScwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawayBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScwShadow(on root: SCNNode) {
        if root.childNode(withName: "htScwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarawayShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarawayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
