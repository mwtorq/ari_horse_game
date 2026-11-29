import SceneKit
import UIKit

/// Soft HT SoftGirthLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVVBlooms(on: root)
        addHVVStems(on: root)
        addHVVLeaves(on: root)
        addHVVBees(on: root)
        addHVVDew(on: root)
        addHVVGrass(on: root)
        addHVVButterfly(on: root)
        addHVVStone(on: root)
        addHVVSoil(on: root)
        addHVVCloth(on: root)
        addHVVBase(on: root)
        addHVVShadow(on: root)
        polishSoftGirthLabelMossCrestMaterials(on: root)
    }

    private static func addHVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVVStems(on root: SCNNode) {
        if root.childNode(withName: "htHVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVVBees(on root: SCNNode) {
        if root.childNode(withName: "htHVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVVDew(on root: SCNNode) {
        if root.childNode(withName: "htHVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVVStone(on root: SCNNode) {
        if root.childNode(withName: "htHVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVVBase(on root: SCNNode) {
        if root.childNode(withName: "htHVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
