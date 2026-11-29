import SceneKit
import UIKit

/// Soft HT SoftBootLegSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTUBlooms(on: root)
        addHTUStems(on: root)
        addHTULeaves(on: root)
        addHTUBees(on: root)
        addHTUDew(on: root)
        addHTUGrass(on: root)
        addHTUButterfly(on: root)
        addHTUStone(on: root)
        addHTUSoil(on: root)
        addHTUCloth(on: root)
        addHTUBase(on: root)
        addHTUShadow(on: root)
        polishSoftBootLegSignMossCrestMaterials(on: root)
    }

    private static func addHTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTUStems(on root: SCNNode) {
        if root.childNode(withName: "htHTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTUBees(on root: SCNNode) {
        if root.childNode(withName: "htHTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTUDew(on root: SCNNode) {
        if root.childNode(withName: "htHTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTUStone(on root: SCNNode) {
        if root.childNode(withName: "htHTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTUBase(on root: SCNNode) {
        if root.childNode(withName: "htHTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
