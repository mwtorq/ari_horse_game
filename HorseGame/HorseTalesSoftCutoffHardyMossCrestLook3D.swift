import SceneKit
import UIKit

/// Soft HT SoftCutoffHardyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCutoffHardyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYUBlooms(on: root)
        addEYUStems(on: root)
        addEYULeaves(on: root)
        addEYUBees(on: root)
        addEYUDew(on: root)
        addEYUGrass(on: root)
        addEYUButterfly(on: root)
        addEYUStone(on: root)
        addEYUSoil(on: root)
        addEYUCloth(on: root)
        addEYUBase(on: root)
        addEYUShadow(on: root)
        polishSoftCutoffHardyMossCrestMaterials(on: root)
    }

    private static func addEYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCutoffHardyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYUStems(on root: SCNNode) {
        if root.childNode(withName: "htEYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCutoffHardyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCutoffHardyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYUBees(on root: SCNNode) {
        if root.childNode(withName: "htEYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCutoffHardyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYUDew(on root: SCNNode) {
        if root.childNode(withName: "htEYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCutoffHardyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCutoffHardyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCutoffHardyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYUStone(on root: SCNNode) {
        if root.childNode(withName: "htEYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCutoffHardyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCutoffHardyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCutoffHardyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYUBase(on root: SCNNode) {
        if root.childNode(withName: "htEYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCutoffHardyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCutoffHardyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCutoffHardyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
