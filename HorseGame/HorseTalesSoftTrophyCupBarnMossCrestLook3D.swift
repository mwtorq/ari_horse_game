import SceneKit
import UIKit

/// Soft HT SoftTrophyCupBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyCupBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOUBlooms(on: root)
        addIOUStems(on: root)
        addIOULeaves(on: root)
        addIOUBees(on: root)
        addIOUDew(on: root)
        addIOUGrass(on: root)
        addIOUButterfly(on: root)
        addIOUStone(on: root)
        addIOUSoil(on: root)
        addIOUCloth(on: root)
        addIOUBase(on: root)
        addIOUShadow(on: root)
        polishSoftTrophyCupBarnMossCrestMaterials(on: root)
    }

    private static func addIOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyCupBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOUStems(on root: SCNNode) {
        if root.childNode(withName: "htIOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyCupBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyCupBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOUBees(on root: SCNNode) {
        if root.childNode(withName: "htIOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyCupBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOUDew(on root: SCNNode) {
        if root.childNode(withName: "htIOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyCupBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyCupBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyCupBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOUStone(on root: SCNNode) {
        if root.childNode(withName: "htIOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyCupBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyCupBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyCupBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOUBase(on root: SCNNode) {
        if root.childNode(withName: "htIOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyCupBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyCupBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyCupBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
