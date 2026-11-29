import SceneKit
import UIKit

/// Soft HT SoftEdgingPlasticMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgingPlasticMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOEBlooms(on: root)
        addDOEStems(on: root)
        addDOELeaves(on: root)
        addDOEBees(on: root)
        addDOEDew(on: root)
        addDOEGrass(on: root)
        addDOEButterfly(on: root)
        addDOEStone(on: root)
        addDOESoil(on: root)
        addDOECloth(on: root)
        addDOEBase(on: root)
        addDOEShadow(on: root)
        polishSoftEdgingPlasticMossCrestMaterials(on: root)
    }

    private static func addDOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgingPlasticMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOEStems(on root: SCNNode) {
        if root.childNode(withName: "htDOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgingPlasticMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgingPlasticMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOEBees(on root: SCNNode) {
        if root.childNode(withName: "htDOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgingPlasticMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOEDew(on root: SCNNode) {
        if root.childNode(withName: "htDOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgingPlasticMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgingPlasticMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgingPlasticMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOEStone(on root: SCNNode) {
        if root.childNode(withName: "htDOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgingPlasticMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOESoil(on root: SCNNode) {
        if root.childNode(withName: "htDOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgingPlasticMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOECloth(on root: SCNNode) {
        if root.childNode(withName: "htDOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgingPlasticMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOEBase(on root: SCNNode) {
        if root.childNode(withName: "htDOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgingPlasticMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgingPlasticMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgingPlasticMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
