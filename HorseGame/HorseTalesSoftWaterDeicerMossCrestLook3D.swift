import SceneKit
import UIKit

/// Soft HT SoftWaterDeicerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterDeicerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWVBlooms(on: root)
        addGWVStems(on: root)
        addGWVLeaves(on: root)
        addGWVBees(on: root)
        addGWVDew(on: root)
        addGWVGrass(on: root)
        addGWVButterfly(on: root)
        addGWVStone(on: root)
        addGWVSoil(on: root)
        addGWVCloth(on: root)
        addGWVBase(on: root)
        addGWVShadow(on: root)
        polishSoftWaterDeicerMossCrestMaterials(on: root)
    }

    private static func addGWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterDeicerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWVStems(on root: SCNNode) {
        if root.childNode(withName: "htGWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterDeicerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterDeicerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWVBees(on root: SCNNode) {
        if root.childNode(withName: "htGWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterDeicerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWVDew(on root: SCNNode) {
        if root.childNode(withName: "htGWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterDeicerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterDeicerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterDeicerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWVStone(on root: SCNNode) {
        if root.childNode(withName: "htGWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterDeicerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterDeicerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterDeicerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWVBase(on root: SCNNode) {
        if root.childNode(withName: "htGWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterDeicerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterDeicerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterDeicerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
