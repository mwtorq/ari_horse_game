import SceneKit
import UIKit

/// Soft HT SoftCottageBorderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottageBorderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQSBlooms(on: root)
        addAQSStems(on: root)
        addAQSLeaves(on: root)
        addAQSBees(on: root)
        addAQSDew(on: root)
        addAQSGrass(on: root)
        addAQSButterfly(on: root)
        addAQSStone(on: root)
        addAQSSoil(on: root)
        addAQSCloth(on: root)
        addAQSBase(on: root)
        addAQSShadow(on: root)
        polishSoftCottageBorderMossCrestMaterials(on: root)
    }

    private static func addAQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottageBorderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQSStems(on root: SCNNode) {
        if root.childNode(withName: "htAQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottageBorderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottageBorderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQSBees(on root: SCNNode) {
        if root.childNode(withName: "htAQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottageBorderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQSDew(on root: SCNNode) {
        if root.childNode(withName: "htAQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottageBorderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottageBorderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottageBorderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQSStone(on root: SCNNode) {
        if root.childNode(withName: "htAQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottageBorderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottageBorderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottageBorderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQSBase(on root: SCNNode) {
        if root.childNode(withName: "htAQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottageBorderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottageBorderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottageBorderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
