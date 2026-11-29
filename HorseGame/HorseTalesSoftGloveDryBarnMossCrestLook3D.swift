import SceneKit
import UIKit

/// Soft HT SoftGloveDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEVBlooms(on: root)
        addIEVStems(on: root)
        addIEVLeaves(on: root)
        addIEVBees(on: root)
        addIEVDew(on: root)
        addIEVGrass(on: root)
        addIEVButterfly(on: root)
        addIEVStone(on: root)
        addIEVSoil(on: root)
        addIEVCloth(on: root)
        addIEVBase(on: root)
        addIEVShadow(on: root)
        polishSoftGloveDryBarnMossCrestMaterials(on: root)
    }

    private static func addIEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEVStems(on root: SCNNode) {
        if root.childNode(withName: "htIEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEVBees(on root: SCNNode) {
        if root.childNode(withName: "htIEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEVDew(on root: SCNNode) {
        if root.childNode(withName: "htIEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEVStone(on root: SCNNode) {
        if root.childNode(withName: "htIEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEVBase(on root: SCNNode) {
        if root.childNode(withName: "htIEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGloveDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
