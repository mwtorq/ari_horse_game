import SceneKit
import UIKit

/// Soft HT SoftTeaRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOEBlooms(on: root)
        addAOEStems(on: root)
        addAOELeaves(on: root)
        addAOEBees(on: root)
        addAOEDew(on: root)
        addAOEGrass(on: root)
        addAOEButterfly(on: root)
        addAOEStone(on: root)
        addAOESoil(on: root)
        addAOECloth(on: root)
        addAOEBase(on: root)
        addAOEShadow(on: root)
        polishSoftTeaRoseMossCrestMaterials(on: root)
    }

    private static func addAOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOEStems(on root: SCNNode) {
        if root.childNode(withName: "htAOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOEBees(on root: SCNNode) {
        if root.childNode(withName: "htAOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOEDew(on root: SCNNode) {
        if root.childNode(withName: "htAOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOEStone(on root: SCNNode) {
        if root.childNode(withName: "htAOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOESoil(on root: SCNNode) {
        if root.childNode(withName: "htAOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeaRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOECloth(on root: SCNNode) {
        if root.childNode(withName: "htAOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeaRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOEBase(on root: SCNNode) {
        if root.childNode(withName: "htAOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeaRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeaRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
