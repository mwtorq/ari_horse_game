import SceneKit
import UIKit

/// Soft HT SoftCropClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAUBlooms(on: root)
        addIAUStems(on: root)
        addIAULeaves(on: root)
        addIAUBees(on: root)
        addIAUDew(on: root)
        addIAUGrass(on: root)
        addIAUButterfly(on: root)
        addIAUStone(on: root)
        addIAUSoil(on: root)
        addIAUCloth(on: root)
        addIAUBase(on: root)
        addIAUShadow(on: root)
        polishSoftCropClockBarnMossCrestMaterials(on: root)
    }

    private static func addIAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAUStems(on root: SCNNode) {
        if root.childNode(withName: "htIAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAUBees(on root: SCNNode) {
        if root.childNode(withName: "htIAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAUDew(on root: SCNNode) {
        if root.childNode(withName: "htIAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAUStone(on root: SCNNode) {
        if root.childNode(withName: "htIAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAUBase(on root: SCNNode) {
        if root.childNode(withName: "htIAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
