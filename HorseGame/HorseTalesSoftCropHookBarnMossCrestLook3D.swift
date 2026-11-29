import SceneKit
import UIKit

/// Soft HT SoftCropHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAGBlooms(on: root)
        addIAGStems(on: root)
        addIAGLeaves(on: root)
        addIAGBees(on: root)
        addIAGDew(on: root)
        addIAGGrass(on: root)
        addIAGButterfly(on: root)
        addIAGStone(on: root)
        addIAGSoil(on: root)
        addIAGCloth(on: root)
        addIAGBase(on: root)
        addIAGShadow(on: root)
        polishSoftCropHookBarnMossCrestMaterials(on: root)
    }

    private static func addIAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAGStems(on root: SCNNode) {
        if root.childNode(withName: "htIAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAGBees(on root: SCNNode) {
        if root.childNode(withName: "htIAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAGDew(on root: SCNNode) {
        if root.childNode(withName: "htIAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAGStone(on root: SCNNode) {
        if root.childNode(withName: "htIAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAGBase(on root: SCNNode) {
        if root.childNode(withName: "htIAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
