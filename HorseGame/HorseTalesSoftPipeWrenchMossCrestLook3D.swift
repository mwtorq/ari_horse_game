import SceneKit
import UIKit

/// Soft HT SoftPipeWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipeWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWBBlooms(on: root)
        addCWBStems(on: root)
        addCWBLeaves(on: root)
        addCWBBees(on: root)
        addCWBDew(on: root)
        addCWBGrass(on: root)
        addCWBButterfly(on: root)
        addCWBStone(on: root)
        addCWBSoil(on: root)
        addCWBCloth(on: root)
        addCWBBase(on: root)
        addCWBShadow(on: root)
        polishSoftPipeWrenchMossCrestMaterials(on: root)
    }

    private static func addCWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipeWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWBStems(on root: SCNNode) {
        if root.childNode(withName: "htCWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipeWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipeWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWBBees(on root: SCNNode) {
        if root.childNode(withName: "htCWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipeWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWBDew(on root: SCNNode) {
        if root.childNode(withName: "htCWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipeWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipeWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipeWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWBStone(on root: SCNNode) {
        if root.childNode(withName: "htCWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipeWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPipeWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPipeWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWBBase(on root: SCNNode) {
        if root.childNode(withName: "htCWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPipeWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPipeWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipeWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
