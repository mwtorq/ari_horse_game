import SceneKit
import UIKit

/// Soft HT SoftCropBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAMBlooms(on: root)
        addIAMStems(on: root)
        addIAMLeaves(on: root)
        addIAMBees(on: root)
        addIAMDew(on: root)
        addIAMGrass(on: root)
        addIAMButterfly(on: root)
        addIAMStone(on: root)
        addIAMSoil(on: root)
        addIAMCloth(on: root)
        addIAMBase(on: root)
        addIAMShadow(on: root)
        polishSoftCropBrushMossCrestMaterials(on: root)
    }

    private static func addIAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAMStems(on root: SCNNode) {
        if root.childNode(withName: "htIAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAMBees(on root: SCNNode) {
        if root.childNode(withName: "htIAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAMDew(on root: SCNNode) {
        if root.childNode(withName: "htIAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAMStone(on root: SCNNode) {
        if root.childNode(withName: "htIAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAMBase(on root: SCNNode) {
        if root.childNode(withName: "htIAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCropBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
