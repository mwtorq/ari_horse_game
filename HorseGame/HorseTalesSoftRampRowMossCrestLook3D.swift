import SceneKit
import UIKit

/// Soft HT SoftRampRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRampRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHUBlooms(on: root)
        addAHUStems(on: root)
        addAHULeaves(on: root)
        addAHUBees(on: root)
        addAHUDew(on: root)
        addAHUGrass(on: root)
        addAHUButterfly(on: root)
        addAHUStone(on: root)
        addAHUSoil(on: root)
        addAHUCloth(on: root)
        addAHUBase(on: root)
        addAHUShadow(on: root)
        polishSoftRampRowMossCrestMaterials(on: root)
    }

    private static func addAHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRampRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHUStems(on root: SCNNode) {
        if root.childNode(withName: "htAHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRampRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRampRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHUBees(on root: SCNNode) {
        if root.childNode(withName: "htAHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRampRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHUDew(on root: SCNNode) {
        if root.childNode(withName: "htAHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRampRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRampRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRampRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHUStone(on root: SCNNode) {
        if root.childNode(withName: "htAHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRampRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRampRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRampRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHUBase(on root: SCNNode) {
        if root.childNode(withName: "htAHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRampRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRampRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRampRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
