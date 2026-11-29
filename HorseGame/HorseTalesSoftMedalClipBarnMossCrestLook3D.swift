import SceneKit
import UIKit

/// Soft HT SoftMedalClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQZBlooms(on: root)
        addIQZStems(on: root)
        addIQZLeaves(on: root)
        addIQZBees(on: root)
        addIQZDew(on: root)
        addIQZGrass(on: root)
        addIQZButterfly(on: root)
        addIQZStone(on: root)
        addIQZSoil(on: root)
        addIQZCloth(on: root)
        addIQZBase(on: root)
        addIQZShadow(on: root)
        polishSoftMedalClipBarnMossCrestMaterials(on: root)
    }

    private static func addIQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQZStems(on root: SCNNode) {
        if root.childNode(withName: "htIQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQZBees(on root: SCNNode) {
        if root.childNode(withName: "htIQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQZDew(on root: SCNNode) {
        if root.childNode(withName: "htIQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQZStone(on root: SCNNode) {
        if root.childNode(withName: "htIQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQZBase(on root: SCNNode) {
        if root.childNode(withName: "htIQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
