import SceneKit
import UIKit

/// Soft HT SoftEyePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFUBlooms(on: root)
        addKFUStems(on: root)
        addKFULeaves(on: root)
        addKFUBees(on: root)
        addKFUDew(on: root)
        addKFUGrass(on: root)
        addKFUButterfly(on: root)
        addKFUStone(on: root)
        addKFUSoil(on: root)
        addKFUCloth(on: root)
        addKFUBase(on: root)
        addKFUShadow(on: root)
        polishSoftEyePinBarnMossCrestMaterials(on: root)
    }

    private static func addKFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFUStems(on root: SCNNode) {
        if root.childNode(withName: "htKFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFUBees(on root: SCNNode) {
        if root.childNode(withName: "htKFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFUDew(on root: SCNNode) {
        if root.childNode(withName: "htKFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFUStone(on root: SCNNode) {
        if root.childNode(withName: "htKFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFUBase(on root: SCNNode) {
        if root.childNode(withName: "htKFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
