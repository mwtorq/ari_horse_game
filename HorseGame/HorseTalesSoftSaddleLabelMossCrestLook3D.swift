import SceneKit
import UIKit

/// Soft HT SoftSaddleLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPVBlooms(on: root)
        addHPVStems(on: root)
        addHPVLeaves(on: root)
        addHPVBees(on: root)
        addHPVDew(on: root)
        addHPVGrass(on: root)
        addHPVButterfly(on: root)
        addHPVStone(on: root)
        addHPVSoil(on: root)
        addHPVCloth(on: root)
        addHPVBase(on: root)
        addHPVShadow(on: root)
        polishSoftSaddleLabelMossCrestMaterials(on: root)
    }

    private static func addHPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPVStems(on root: SCNNode) {
        if root.childNode(withName: "htHPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPVBees(on root: SCNNode) {
        if root.childNode(withName: "htHPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPVDew(on root: SCNNode) {
        if root.childNode(withName: "htHPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPVStone(on root: SCNNode) {
        if root.childNode(withName: "htHPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPVBase(on root: SCNNode) {
        if root.childNode(withName: "htHPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaddleLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
