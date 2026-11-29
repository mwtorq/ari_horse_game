import SceneKit
import UIKit

/// Soft HT SoftCropHandleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropHandleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAABlooms(on: root)
        addIAAStems(on: root)
        addIAALeaves(on: root)
        addIAABees(on: root)
        addIAADew(on: root)
        addIAAGrass(on: root)
        addIAAButterfly(on: root)
        addIAAStone(on: root)
        addIAASoil(on: root)
        addIAACloth(on: root)
        addIAABase(on: root)
        addIAAShadow(on: root)
        polishSoftCropHandleBarnMossCrestMaterials(on: root)
    }

    private static func addIAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropHandleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAAStems(on root: SCNNode) {
        if root.childNode(withName: "htIAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropHandleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropHandleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAABees(on root: SCNNode) {
        if root.childNode(withName: "htIAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropHandleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAADew(on root: SCNNode) {
        if root.childNode(withName: "htIAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropHandleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropHandleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropHandleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAAStone(on root: SCNNode) {
        if root.childNode(withName: "htIAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropHandleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAASoil(on root: SCNNode) {
        if root.childNode(withName: "htIAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAACloth(on root: SCNNode) {
        if root.childNode(withName: "htIAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAABase(on root: SCNNode) {
        if root.childNode(withName: "htIAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCropHandleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropHandleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
