import SceneKit
import UIKit

/// Soft HT SoftDovetailSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDovetailSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCVBlooms(on: root)
        addDCVStems(on: root)
        addDCVLeaves(on: root)
        addDCVBees(on: root)
        addDCVDew(on: root)
        addDCVGrass(on: root)
        addDCVButterfly(on: root)
        addDCVStone(on: root)
        addDCVSoil(on: root)
        addDCVCloth(on: root)
        addDCVBase(on: root)
        addDCVShadow(on: root)
        polishSoftDovetailSawMossCrestMaterials(on: root)
    }

    private static func addDCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDovetailSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCVStems(on root: SCNNode) {
        if root.childNode(withName: "htDCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDovetailSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDovetailSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCVBees(on root: SCNNode) {
        if root.childNode(withName: "htDCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDovetailSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCVDew(on root: SCNNode) {
        if root.childNode(withName: "htDCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDovetailSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDovetailSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDovetailSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCVStone(on root: SCNNode) {
        if root.childNode(withName: "htDCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDovetailSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDovetailSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDovetailSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCVBase(on root: SCNNode) {
        if root.childNode(withName: "htDCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDovetailSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDovetailSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDovetailSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
