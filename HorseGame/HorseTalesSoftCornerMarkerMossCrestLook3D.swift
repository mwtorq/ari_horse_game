import SceneKit
import UIKit

/// Soft HT SoftCornerMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZVBlooms(on: root)
        addAZVStems(on: root)
        addAZVLeaves(on: root)
        addAZVBees(on: root)
        addAZVDew(on: root)
        addAZVGrass(on: root)
        addAZVButterfly(on: root)
        addAZVStone(on: root)
        addAZVSoil(on: root)
        addAZVCloth(on: root)
        addAZVBase(on: root)
        addAZVShadow(on: root)
        polishSoftCornerMarkerMossCrestMaterials(on: root)
    }

    private static func addAZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZVStems(on root: SCNNode) {
        if root.childNode(withName: "htAZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZVBees(on root: SCNNode) {
        if root.childNode(withName: "htAZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZVDew(on root: SCNNode) {
        if root.childNode(withName: "htAZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZVStone(on root: SCNNode) {
        if root.childNode(withName: "htAZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZVBase(on root: SCNNode) {
        if root.childNode(withName: "htAZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
