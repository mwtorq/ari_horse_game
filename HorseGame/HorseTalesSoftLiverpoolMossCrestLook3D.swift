import SceneKit
import UIKit

/// Soft HT SoftLiverpoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiverpoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYVBlooms(on: root)
        addAYVStems(on: root)
        addAYVLeaves(on: root)
        addAYVBees(on: root)
        addAYVDew(on: root)
        addAYVGrass(on: root)
        addAYVButterfly(on: root)
        addAYVStone(on: root)
        addAYVSoil(on: root)
        addAYVCloth(on: root)
        addAYVBase(on: root)
        addAYVShadow(on: root)
        polishSoftLiverpoolMossCrestMaterials(on: root)
    }

    private static func addAYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiverpoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYVStems(on root: SCNNode) {
        if root.childNode(withName: "htAYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiverpoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiverpoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYVBees(on root: SCNNode) {
        if root.childNode(withName: "htAYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiverpoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYVDew(on root: SCNNode) {
        if root.childNode(withName: "htAYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiverpoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiverpoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiverpoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYVStone(on root: SCNNode) {
        if root.childNode(withName: "htAYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiverpoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYVBase(on root: SCNNode) {
        if root.childNode(withName: "htAYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiverpoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
