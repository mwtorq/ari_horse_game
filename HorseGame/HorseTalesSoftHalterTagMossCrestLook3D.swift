import SceneKit
import UIKit

/// Soft HT SoftHalterTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSEBlooms(on: root)
        addHSEStems(on: root)
        addHSELeaves(on: root)
        addHSEBees(on: root)
        addHSEDew(on: root)
        addHSEGrass(on: root)
        addHSEButterfly(on: root)
        addHSEStone(on: root)
        addHSESoil(on: root)
        addHSECloth(on: root)
        addHSEBase(on: root)
        addHSEShadow(on: root)
        polishSoftHalterTagMossCrestMaterials(on: root)
    }

    private static func addHSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSEStems(on root: SCNNode) {
        if root.childNode(withName: "htHSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSEBees(on root: SCNNode) {
        if root.childNode(withName: "htHSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSEDew(on root: SCNNode) {
        if root.childNode(withName: "htHSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSEStone(on root: SCNNode) {
        if root.childNode(withName: "htHSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSESoil(on root: SCNNode) {
        if root.childNode(withName: "htHSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSECloth(on root: SCNNode) {
        if root.childNode(withName: "htHSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSEBase(on root: SCNNode) {
        if root.childNode(withName: "htHSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
