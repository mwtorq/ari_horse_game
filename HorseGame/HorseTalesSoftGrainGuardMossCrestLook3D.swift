import SceneKit
import UIKit

/// Soft HT SoftGrainGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUUBlooms(on: root)
        addGUUStems(on: root)
        addGUULeaves(on: root)
        addGUUBees(on: root)
        addGUUDew(on: root)
        addGUUGrass(on: root)
        addGUUButterfly(on: root)
        addGUUStone(on: root)
        addGUUSoil(on: root)
        addGUUCloth(on: root)
        addGUUBase(on: root)
        addGUUShadow(on: root)
        polishSoftGrainGuardMossCrestMaterials(on: root)
    }

    private static func addGUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUUStems(on root: SCNNode) {
        if root.childNode(withName: "htGUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUUBees(on root: SCNNode) {
        if root.childNode(withName: "htGUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUUDew(on root: SCNNode) {
        if root.childNode(withName: "htGUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUUStone(on root: SCNNode) {
        if root.childNode(withName: "htGUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUUBase(on root: SCNNode) {
        if root.childNode(withName: "htGUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
