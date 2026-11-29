import SceneKit
import UIKit

/// Soft HT SoftScallion accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScallionLook3D {

    static func applyAll(on root: SCNNode) {
        addSclBlooms(on: root)
        addSclStems(on: root)
        addSclLeaves(on: root)
        addSclBees(on: root)
        addSclDew(on: root)
        addSclGrass(on: root)
        addSclButterfly(on: root)
        addSclStone(on: root)
        addSclSoil(on: root)
        addSclCloth(on: root)
        addSclBase(on: root)
        addSclShadow(on: root)
        polishSoftScallionMaterials(on: root)
    }

    private static func addSclBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSclBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScallionBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSclStems(on root: SCNNode) {
        if root.childNode(withName: "htSclStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScallionStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSclLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSclLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScallionLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSclBees(on root: SCNNode) {
        if root.childNode(withName: "htSclBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScallionBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSclDew(on root: SCNNode) {
        if root.childNode(withName: "htSclDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScallionDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSclGrass(on root: SCNNode) {
        if root.childNode(withName: "htSclGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScallionGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSclButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSclButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScallionButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSclStone(on root: SCNNode) {
        if root.childNode(withName: "htSclStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScallionStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSclSoil(on root: SCNNode) {
        if root.childNode(withName: "htSclSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScallionSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSclCloth(on root: SCNNode) {
        if root.childNode(withName: "htSclCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScallionCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSclBase(on root: SCNNode) {
        if root.childNode(withName: "htSclBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScallionBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSclShadow(on root: SCNNode) {
        if root.childNode(withName: "htSclShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSclShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScallionShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScallionMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
