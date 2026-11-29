import SceneKit
import UIKit

/// Soft HT SoftEdgeClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGXBlooms(on: root)
        addEGXStems(on: root)
        addEGXLeaves(on: root)
        addEGXBees(on: root)
        addEGXDew(on: root)
        addEGXGrass(on: root)
        addEGXButterfly(on: root)
        addEGXStone(on: root)
        addEGXSoil(on: root)
        addEGXCloth(on: root)
        addEGXBase(on: root)
        addEGXShadow(on: root)
        polishSoftEdgeClampMossCrestMaterials(on: root)
    }

    private static func addEGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGXStems(on root: SCNNode) {
        if root.childNode(withName: "htEGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGXBees(on root: SCNNode) {
        if root.childNode(withName: "htEGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGXDew(on root: SCNNode) {
        if root.childNode(withName: "htEGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGXStone(on root: SCNNode) {
        if root.childNode(withName: "htEGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGXBase(on root: SCNNode) {
        if root.childNode(withName: "htEGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
