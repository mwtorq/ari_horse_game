import SceneKit
import UIKit

/// Soft HT SoftMeadowlarkNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowlarkNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHVBlooms(on: root)
        addBHVStems(on: root)
        addBHVLeaves(on: root)
        addBHVBees(on: root)
        addBHVDew(on: root)
        addBHVGrass(on: root)
        addBHVButterfly(on: root)
        addBHVStone(on: root)
        addBHVSoil(on: root)
        addBHVCloth(on: root)
        addBHVBase(on: root)
        addBHVShadow(on: root)
        polishSoftMeadowlarkNestMossCrestMaterials(on: root)
    }

    private static func addBHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowlarkNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHVStems(on root: SCNNode) {
        if root.childNode(withName: "htBHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowlarkNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowlarkNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHVBees(on root: SCNNode) {
        if root.childNode(withName: "htBHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowlarkNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHVDew(on root: SCNNode) {
        if root.childNode(withName: "htBHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowlarkNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowlarkNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowlarkNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHVStone(on root: SCNNode) {
        if root.childNode(withName: "htBHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowlarkNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMeadowlarkNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMeadowlarkNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHVBase(on root: SCNNode) {
        if root.childNode(withName: "htBHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMeadowlarkNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMeadowlarkNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowlarkNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
