import SceneKit
import UIKit

/// Soft HT SoftRazorStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRazorStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYXBlooms(on: root)
        addDYXStems(on: root)
        addDYXLeaves(on: root)
        addDYXBees(on: root)
        addDYXDew(on: root)
        addDYXGrass(on: root)
        addDYXButterfly(on: root)
        addDYXStone(on: root)
        addDYXSoil(on: root)
        addDYXCloth(on: root)
        addDYXBase(on: root)
        addDYXShadow(on: root)
        polishSoftRazorStandMossCrestMaterials(on: root)
    }

    private static func addDYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRazorStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYXStems(on root: SCNNode) {
        if root.childNode(withName: "htDYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRazorStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRazorStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYXBees(on root: SCNNode) {
        if root.childNode(withName: "htDYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRazorStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYXDew(on root: SCNNode) {
        if root.childNode(withName: "htDYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRazorStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRazorStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRazorStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYXStone(on root: SCNNode) {
        if root.childNode(withName: "htDYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRazorStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRazorStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRazorStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYXBase(on root: SCNNode) {
        if root.childNode(withName: "htDYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRazorStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRazorStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRazorStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
