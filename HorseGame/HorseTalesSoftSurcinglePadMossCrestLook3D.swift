import SceneKit
import UIKit

/// Soft HT SoftSurcinglePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurcinglePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWVBlooms(on: root)
        addBWVStems(on: root)
        addBWVLeaves(on: root)
        addBWVBees(on: root)
        addBWVDew(on: root)
        addBWVGrass(on: root)
        addBWVButterfly(on: root)
        addBWVStone(on: root)
        addBWVSoil(on: root)
        addBWVCloth(on: root)
        addBWVBase(on: root)
        addBWVShadow(on: root)
        polishSoftSurcinglePadMossCrestMaterials(on: root)
    }

    private static func addBWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurcinglePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWVStems(on root: SCNNode) {
        if root.childNode(withName: "htBWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurcinglePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurcinglePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWVBees(on root: SCNNode) {
        if root.childNode(withName: "htBWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurcinglePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWVDew(on root: SCNNode) {
        if root.childNode(withName: "htBWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurcinglePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurcinglePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurcinglePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWVStone(on root: SCNNode) {
        if root.childNode(withName: "htBWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurcinglePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurcinglePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurcinglePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWVBase(on root: SCNNode) {
        if root.childNode(withName: "htBWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurcinglePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurcinglePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurcinglePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
