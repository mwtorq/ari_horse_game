import SceneKit
import UIKit

/// Soft HT SoftBandDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMVBlooms(on: root)
        addKMVStems(on: root)
        addKMVLeaves(on: root)
        addKMVBees(on: root)
        addKMVDew(on: root)
        addKMVGrass(on: root)
        addKMVButterfly(on: root)
        addKMVStone(on: root)
        addKMVSoil(on: root)
        addKMVCloth(on: root)
        addKMVBase(on: root)
        addKMVShadow(on: root)
        polishSoftBandDryBarnMossCrestMaterials(on: root)
    }

    private static func addKMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMVStems(on root: SCNNode) {
        if root.childNode(withName: "htKMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMVBees(on root: SCNNode) {
        if root.childNode(withName: "htKMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMVDew(on root: SCNNode) {
        if root.childNode(withName: "htKMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMVStone(on root: SCNNode) {
        if root.childNode(withName: "htKMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMVBase(on root: SCNNode) {
        if root.childNode(withName: "htKMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
