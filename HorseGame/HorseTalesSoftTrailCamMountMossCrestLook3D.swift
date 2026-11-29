import SceneKit
import UIKit

/// Soft HT SoftTrailCamMountMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailCamMountMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSUBlooms(on: root)
        addDSUStems(on: root)
        addDSULeaves(on: root)
        addDSUBees(on: root)
        addDSUDew(on: root)
        addDSUGrass(on: root)
        addDSUButterfly(on: root)
        addDSUStone(on: root)
        addDSUSoil(on: root)
        addDSUCloth(on: root)
        addDSUBase(on: root)
        addDSUShadow(on: root)
        polishSoftTrailCamMountMossCrestMaterials(on: root)
    }

    private static func addDSUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailCamMountMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSUStems(on root: SCNNode) {
        if root.childNode(withName: "htDSUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailCamMountMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailCamMountMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSUBees(on root: SCNNode) {
        if root.childNode(withName: "htDSUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailCamMountMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSUDew(on root: SCNNode) {
        if root.childNode(withName: "htDSUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailCamMountMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailCamMountMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailCamMountMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSUStone(on root: SCNNode) {
        if root.childNode(withName: "htDSUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailCamMountMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailCamMountMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailCamMountMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSUBase(on root: SCNNode) {
        if root.childNode(withName: "htDSUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailCamMountMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrailCamMountMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailCamMountMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
