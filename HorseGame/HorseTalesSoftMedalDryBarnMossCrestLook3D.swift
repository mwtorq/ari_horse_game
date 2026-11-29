import SceneKit
import UIKit

/// Soft HT SoftMedalDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQVBlooms(on: root)
        addIQVStems(on: root)
        addIQVLeaves(on: root)
        addIQVBees(on: root)
        addIQVDew(on: root)
        addIQVGrass(on: root)
        addIQVButterfly(on: root)
        addIQVStone(on: root)
        addIQVSoil(on: root)
        addIQVCloth(on: root)
        addIQVBase(on: root)
        addIQVShadow(on: root)
        polishSoftMedalDryBarnMossCrestMaterials(on: root)
    }

    private static func addIQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQVStems(on root: SCNNode) {
        if root.childNode(withName: "htIQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQVBees(on root: SCNNode) {
        if root.childNode(withName: "htIQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQVDew(on root: SCNNode) {
        if root.childNode(withName: "htIQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQVStone(on root: SCNNode) {
        if root.childNode(withName: "htIQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQVBase(on root: SCNNode) {
        if root.childNode(withName: "htIQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
