import SceneKit
import UIKit

/// Soft HT SoftPeonyBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeonyBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANVBlooms(on: root)
        addANVStems(on: root)
        addANVLeaves(on: root)
        addANVBees(on: root)
        addANVDew(on: root)
        addANVGrass(on: root)
        addANVButterfly(on: root)
        addANVStone(on: root)
        addANVSoil(on: root)
        addANVCloth(on: root)
        addANVBase(on: root)
        addANVShadow(on: root)
        polishSoftPeonyBedMossCrestMaterials(on: root)
    }

    private static func addANVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeonyBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANVStems(on root: SCNNode) {
        if root.childNode(withName: "htANVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeonyBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeonyBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANVBees(on root: SCNNode) {
        if root.childNode(withName: "htANVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeonyBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANVDew(on root: SCNNode) {
        if root.childNode(withName: "htANVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeonyBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANVGrass(on root: SCNNode) {
        if root.childNode(withName: "htANVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeonyBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeonyBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANVStone(on root: SCNNode) {
        if root.childNode(withName: "htANVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeonyBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANVSoil(on root: SCNNode) {
        if root.childNode(withName: "htANVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPeonyBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANVCloth(on root: SCNNode) {
        if root.childNode(withName: "htANVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPeonyBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANVBase(on root: SCNNode) {
        if root.childNode(withName: "htANVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPeonyBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANVShadow(on root: SCNNode) {
        if root.childNode(withName: "htANVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPeonyBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeonyBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
