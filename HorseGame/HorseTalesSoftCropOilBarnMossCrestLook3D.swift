import SceneKit
import UIKit

/// Soft HT SoftCropOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAIBlooms(on: root)
        addIAIStems(on: root)
        addIAILeaves(on: root)
        addIAIBees(on: root)
        addIAIDew(on: root)
        addIAIGrass(on: root)
        addIAIButterfly(on: root)
        addIAIStone(on: root)
        addIAISoil(on: root)
        addIAICloth(on: root)
        addIAIBase(on: root)
        addIAIShadow(on: root)
        polishSoftCropOilBarnMossCrestMaterials(on: root)
    }

    private static func addIAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAIStems(on root: SCNNode) {
        if root.childNode(withName: "htIAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAIBees(on root: SCNNode) {
        if root.childNode(withName: "htIAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAIDew(on root: SCNNode) {
        if root.childNode(withName: "htIAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAIStone(on root: SCNNode) {
        if root.childNode(withName: "htIAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAISoil(on root: SCNNode) {
        if root.childNode(withName: "htIAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAICloth(on root: SCNNode) {
        if root.childNode(withName: "htIAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAIBase(on root: SCNNode) {
        if root.childNode(withName: "htIAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCropOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
