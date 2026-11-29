import SceneKit
import UIKit

/// Soft HT SoftSundialBaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSundialBaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPUBlooms(on: root)
        addAPUStems(on: root)
        addAPULeaves(on: root)
        addAPUBees(on: root)
        addAPUDew(on: root)
        addAPUGrass(on: root)
        addAPUButterfly(on: root)
        addAPUStone(on: root)
        addAPUSoil(on: root)
        addAPUCloth(on: root)
        addAPUBase(on: root)
        addAPUShadow(on: root)
        polishSoftSundialBaseMossCrestMaterials(on: root)
    }

    private static func addAPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSundialBaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPUStems(on root: SCNNode) {
        if root.childNode(withName: "htAPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSundialBaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSundialBaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPUBees(on root: SCNNode) {
        if root.childNode(withName: "htAPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSundialBaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPUDew(on root: SCNNode) {
        if root.childNode(withName: "htAPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSundialBaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSundialBaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSundialBaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPUStone(on root: SCNNode) {
        if root.childNode(withName: "htAPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSundialBaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSundialBaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSundialBaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPUBase(on root: SCNNode) {
        if root.childNode(withName: "htAPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSundialBaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSundialBaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSundialBaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
