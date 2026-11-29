import SceneKit
import UIKit

/// Soft HT SoftCrestClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVVBlooms(on: root)
        addJVVStems(on: root)
        addJVVLeaves(on: root)
        addJVVBees(on: root)
        addJVVDew(on: root)
        addJVVGrass(on: root)
        addJVVButterfly(on: root)
        addJVVStone(on: root)
        addJVVSoil(on: root)
        addJVVCloth(on: root)
        addJVVBase(on: root)
        addJVVShadow(on: root)
        polishSoftCrestClipBarnMossCrestMaterials(on: root)
    }

    private static func addJVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVVStems(on root: SCNNode) {
        if root.childNode(withName: "htJVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVVBees(on root: SCNNode) {
        if root.childNode(withName: "htJVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVVDew(on root: SCNNode) {
        if root.childNode(withName: "htJVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVVStone(on root: SCNNode) {
        if root.childNode(withName: "htJVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVVBase(on root: SCNNode) {
        if root.childNode(withName: "htJVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrestClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
