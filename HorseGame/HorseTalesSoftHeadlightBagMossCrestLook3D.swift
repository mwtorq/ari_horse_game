import SceneKit
import UIKit

/// Soft HT SoftHeadlightBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeadlightBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERUBlooms(on: root)
        addERUStems(on: root)
        addERULeaves(on: root)
        addERUBees(on: root)
        addERUDew(on: root)
        addERUGrass(on: root)
        addERUButterfly(on: root)
        addERUStone(on: root)
        addERUSoil(on: root)
        addERUCloth(on: root)
        addERUBase(on: root)
        addERUShadow(on: root)
        polishSoftHeadlightBagMossCrestMaterials(on: root)
    }

    private static func addERUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeadlightBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERUStems(on root: SCNNode) {
        if root.childNode(withName: "htERUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeadlightBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERULeaves(on root: SCNNode) {
        if root.childNode(withName: "htERULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeadlightBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERUBees(on root: SCNNode) {
        if root.childNode(withName: "htERUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeadlightBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERUDew(on root: SCNNode) {
        if root.childNode(withName: "htERUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeadlightBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERUGrass(on root: SCNNode) {
        if root.childNode(withName: "htERUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeadlightBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeadlightBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERUStone(on root: SCNNode) {
        if root.childNode(withName: "htERUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeadlightBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERUSoil(on root: SCNNode) {
        if root.childNode(withName: "htERUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeadlightBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERUCloth(on root: SCNNode) {
        if root.childNode(withName: "htERUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeadlightBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERUBase(on root: SCNNode) {
        if root.childNode(withName: "htERUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeadlightBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERUShadow(on root: SCNNode) {
        if root.childNode(withName: "htERUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeadlightBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeadlightBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
