import SceneKit
import UIKit

/// Soft HT SoftPlaqueLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXVBlooms(on: root)
        addIXVStems(on: root)
        addIXVLeaves(on: root)
        addIXVBees(on: root)
        addIXVDew(on: root)
        addIXVGrass(on: root)
        addIXVButterfly(on: root)
        addIXVStone(on: root)
        addIXVSoil(on: root)
        addIXVCloth(on: root)
        addIXVBase(on: root)
        addIXVShadow(on: root)
        polishSoftPlaqueLabelMossCrestMaterials(on: root)
    }

    private static func addIXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXVStems(on root: SCNNode) {
        if root.childNode(withName: "htIXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXVBees(on root: SCNNode) {
        if root.childNode(withName: "htIXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXVDew(on root: SCNNode) {
        if root.childNode(withName: "htIXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXVStone(on root: SCNNode) {
        if root.childNode(withName: "htIXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXVBase(on root: SCNNode) {
        if root.childNode(withName: "htIXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
