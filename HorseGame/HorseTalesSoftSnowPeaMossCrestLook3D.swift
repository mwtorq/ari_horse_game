import SceneKit
import UIKit

/// Soft HT SoftSnowPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABVBlooms(on: root)
        addABVStems(on: root)
        addABVLeaves(on: root)
        addABVBees(on: root)
        addABVDew(on: root)
        addABVGrass(on: root)
        addABVButterfly(on: root)
        addABVStone(on: root)
        addABVSoil(on: root)
        addABVCloth(on: root)
        addABVBase(on: root)
        addABVShadow(on: root)
        polishSoftSnowPeaMossCrestMaterials(on: root)
    }

    private static func addABVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABVStems(on root: SCNNode) {
        if root.childNode(withName: "htABVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABVBees(on root: SCNNode) {
        if root.childNode(withName: "htABVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABVDew(on root: SCNNode) {
        if root.childNode(withName: "htABVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABVGrass(on root: SCNNode) {
        if root.childNode(withName: "htABVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABVStone(on root: SCNNode) {
        if root.childNode(withName: "htABVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABVSoil(on root: SCNNode) {
        if root.childNode(withName: "htABVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSnowPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABVCloth(on root: SCNNode) {
        if root.childNode(withName: "htABVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSnowPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABVBase(on root: SCNNode) {
        if root.childNode(withName: "htABVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSnowPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABVShadow(on root: SCNNode) {
        if root.childNode(withName: "htABVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSnowPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
