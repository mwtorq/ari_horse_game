import SceneKit
import UIKit

/// Soft HT SoftSemenExtenderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSemenExtenderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBVBlooms(on: root)
        addGBVStems(on: root)
        addGBVLeaves(on: root)
        addGBVBees(on: root)
        addGBVDew(on: root)
        addGBVGrass(on: root)
        addGBVButterfly(on: root)
        addGBVStone(on: root)
        addGBVSoil(on: root)
        addGBVCloth(on: root)
        addGBVBase(on: root)
        addGBVShadow(on: root)
        polishSoftSemenExtenderMossCrestMaterials(on: root)
    }

    private static func addGBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSemenExtenderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBVStems(on root: SCNNode) {
        if root.childNode(withName: "htGBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSemenExtenderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSemenExtenderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBVBees(on root: SCNNode) {
        if root.childNode(withName: "htGBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSemenExtenderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBVDew(on root: SCNNode) {
        if root.childNode(withName: "htGBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSemenExtenderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSemenExtenderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSemenExtenderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBVStone(on root: SCNNode) {
        if root.childNode(withName: "htGBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSemenExtenderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSemenExtenderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSemenExtenderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBVBase(on root: SCNNode) {
        if root.childNode(withName: "htGBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSemenExtenderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSemenExtenderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSemenExtenderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
