import SceneKit
import UIKit

/// Soft HT SoftBrushBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYXBlooms(on: root)
        addAYXStems(on: root)
        addAYXLeaves(on: root)
        addAYXBees(on: root)
        addAYXDew(on: root)
        addAYXGrass(on: root)
        addAYXButterfly(on: root)
        addAYXStone(on: root)
        addAYXSoil(on: root)
        addAYXCloth(on: root)
        addAYXBase(on: root)
        addAYXShadow(on: root)
        polishSoftBrushBoxMossCrestMaterials(on: root)
    }

    private static func addAYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYXStems(on root: SCNNode) {
        if root.childNode(withName: "htAYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYXBees(on root: SCNNode) {
        if root.childNode(withName: "htAYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYXDew(on root: SCNNode) {
        if root.childNode(withName: "htAYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYXStone(on root: SCNNode) {
        if root.childNode(withName: "htAYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYXBase(on root: SCNNode) {
        if root.childNode(withName: "htAYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBrushBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
