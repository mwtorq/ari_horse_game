import SceneKit
import UIKit

/// Soft HT SoftMedalLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQLBlooms(on: root)
        addIQLStems(on: root)
        addIQLLeaves(on: root)
        addIQLBees(on: root)
        addIQLDew(on: root)
        addIQLGrass(on: root)
        addIQLButterfly(on: root)
        addIQLStone(on: root)
        addIQLSoil(on: root)
        addIQLCloth(on: root)
        addIQLBase(on: root)
        addIQLShadow(on: root)
        polishSoftMedalLabelMossCrestMaterials(on: root)
    }

    private static func addIQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQLStems(on root: SCNNode) {
        if root.childNode(withName: "htIQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQLBees(on root: SCNNode) {
        if root.childNode(withName: "htIQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQLDew(on root: SCNNode) {
        if root.childNode(withName: "htIQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQLStone(on root: SCNNode) {
        if root.childNode(withName: "htIQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQLBase(on root: SCNNode) {
        if root.childNode(withName: "htIQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMedalLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
