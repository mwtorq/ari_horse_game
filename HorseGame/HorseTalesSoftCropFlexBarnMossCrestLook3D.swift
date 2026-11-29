import SceneKit
import UIKit

/// Soft HT SoftCropFlexBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropFlexBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAZBlooms(on: root)
        addIAZStems(on: root)
        addIAZLeaves(on: root)
        addIAZBees(on: root)
        addIAZDew(on: root)
        addIAZGrass(on: root)
        addIAZButterfly(on: root)
        addIAZStone(on: root)
        addIAZSoil(on: root)
        addIAZCloth(on: root)
        addIAZBase(on: root)
        addIAZShadow(on: root)
        polishSoftCropFlexBarnMossCrestMaterials(on: root)
    }

    private static func addIAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropFlexBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAZStems(on root: SCNNode) {
        if root.childNode(withName: "htIAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropFlexBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropFlexBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAZBees(on root: SCNNode) {
        if root.childNode(withName: "htIAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropFlexBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAZDew(on root: SCNNode) {
        if root.childNode(withName: "htIAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropFlexBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropFlexBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropFlexBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAZStone(on root: SCNNode) {
        if root.childNode(withName: "htIAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropFlexBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropFlexBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropFlexBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAZBase(on root: SCNNode) {
        if root.childNode(withName: "htIAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropFlexBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropFlexBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropFlexBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
