import SceneKit
import UIKit

/// Soft HT SoftGloveGripBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveGripBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDVBlooms(on: root)
        addIDVStems(on: root)
        addIDVLeaves(on: root)
        addIDVBees(on: root)
        addIDVDew(on: root)
        addIDVGrass(on: root)
        addIDVButterfly(on: root)
        addIDVStone(on: root)
        addIDVSoil(on: root)
        addIDVCloth(on: root)
        addIDVBase(on: root)
        addIDVShadow(on: root)
        polishSoftGloveGripBarnMossCrestMaterials(on: root)
    }

    private static func addIDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveGripBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDVStems(on root: SCNNode) {
        if root.childNode(withName: "htIDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveGripBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveGripBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDVBees(on root: SCNNode) {
        if root.childNode(withName: "htIDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveGripBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDVDew(on root: SCNNode) {
        if root.childNode(withName: "htIDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveGripBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveGripBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveGripBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDVStone(on root: SCNNode) {
        if root.childNode(withName: "htIDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveGripBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveGripBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveGripBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDVBase(on root: SCNNode) {
        if root.childNode(withName: "htIDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveGripBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveGripBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveGripBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
