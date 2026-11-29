import SceneKit
import UIKit

/// Soft HT SoftJunctionBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJunctionBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAXBlooms(on: root)
        addEAXStems(on: root)
        addEAXLeaves(on: root)
        addEAXBees(on: root)
        addEAXDew(on: root)
        addEAXGrass(on: root)
        addEAXButterfly(on: root)
        addEAXStone(on: root)
        addEAXSoil(on: root)
        addEAXCloth(on: root)
        addEAXBase(on: root)
        addEAXShadow(on: root)
        polishSoftJunctionBoxMossCrestMaterials(on: root)
    }

    private static func addEAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJunctionBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAXStems(on root: SCNNode) {
        if root.childNode(withName: "htEAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJunctionBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJunctionBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAXBees(on root: SCNNode) {
        if root.childNode(withName: "htEAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJunctionBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAXDew(on root: SCNNode) {
        if root.childNode(withName: "htEAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJunctionBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJunctionBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJunctionBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAXStone(on root: SCNNode) {
        if root.childNode(withName: "htEAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJunctionBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJunctionBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJunctionBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAXBase(on root: SCNNode) {
        if root.childNode(withName: "htEAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJunctionBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJunctionBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJunctionBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
