import SceneKit
import UIKit

/// Soft HT SoftRoundPenHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBVBlooms(on: root)
        addHBVStems(on: root)
        addHBVLeaves(on: root)
        addHBVBees(on: root)
        addHBVDew(on: root)
        addHBVGrass(on: root)
        addHBVButterfly(on: root)
        addHBVStone(on: root)
        addHBVSoil(on: root)
        addHBVCloth(on: root)
        addHBVBase(on: root)
        addHBVShadow(on: root)
        polishSoftRoundPenHoseMossCrestMaterials(on: root)
    }

    private static func addHBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBVStems(on root: SCNNode) {
        if root.childNode(withName: "htHBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBVBees(on root: SCNNode) {
        if root.childNode(withName: "htHBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBVDew(on root: SCNNode) {
        if root.childNode(withName: "htHBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBVStone(on root: SCNNode) {
        if root.childNode(withName: "htHBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBVBase(on root: SCNNode) {
        if root.childNode(withName: "htHBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
