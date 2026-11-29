import SceneKit
import UIKit

/// Soft HT SoftCropClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAVBlooms(on: root)
        addIAVStems(on: root)
        addIAVLeaves(on: root)
        addIAVBees(on: root)
        addIAVDew(on: root)
        addIAVGrass(on: root)
        addIAVButterfly(on: root)
        addIAVStone(on: root)
        addIAVSoil(on: root)
        addIAVCloth(on: root)
        addIAVBase(on: root)
        addIAVShadow(on: root)
        polishSoftCropClipBarnMossCrestMaterials(on: root)
    }

    private static func addIAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAVStems(on root: SCNNode) {
        if root.childNode(withName: "htIAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAVBees(on root: SCNNode) {
        if root.childNode(withName: "htIAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAVDew(on root: SCNNode) {
        if root.childNode(withName: "htIAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAVStone(on root: SCNNode) {
        if root.childNode(withName: "htIAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAVBase(on root: SCNNode) {
        if root.childNode(withName: "htIAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
