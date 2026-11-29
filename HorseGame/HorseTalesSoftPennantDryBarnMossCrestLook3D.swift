import SceneKit
import UIKit

/// Soft HT SoftPennantDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVVBlooms(on: root)
        addIVVStems(on: root)
        addIVVLeaves(on: root)
        addIVVBees(on: root)
        addIVVDew(on: root)
        addIVVGrass(on: root)
        addIVVButterfly(on: root)
        addIVVStone(on: root)
        addIVVSoil(on: root)
        addIVVCloth(on: root)
        addIVVBase(on: root)
        addIVVShadow(on: root)
        polishSoftPennantDryBarnMossCrestMaterials(on: root)
    }

    private static func addIVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVVStems(on root: SCNNode) {
        if root.childNode(withName: "htIVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVVBees(on root: SCNNode) {
        if root.childNode(withName: "htIVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVVDew(on root: SCNNode) {
        if root.childNode(withName: "htIVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVVStone(on root: SCNNode) {
        if root.childNode(withName: "htIVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVVBase(on root: SCNNode) {
        if root.childNode(withName: "htIVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
