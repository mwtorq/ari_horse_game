import SceneKit
import UIKit

/// Soft HT SoftBarClampSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarClampSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFNBlooms(on: root)
        addDFNStems(on: root)
        addDFNLeaves(on: root)
        addDFNBees(on: root)
        addDFNDew(on: root)
        addDFNGrass(on: root)
        addDFNButterfly(on: root)
        addDFNStone(on: root)
        addDFNSoil(on: root)
        addDFNCloth(on: root)
        addDFNBase(on: root)
        addDFNShadow(on: root)
        polishSoftBarClampSetMossCrestMaterials(on: root)
    }

    private static func addDFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarClampSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFNStems(on root: SCNNode) {
        if root.childNode(withName: "htDFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarClampSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarClampSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFNBees(on root: SCNNode) {
        if root.childNode(withName: "htDFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarClampSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFNDew(on root: SCNNode) {
        if root.childNode(withName: "htDFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarClampSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarClampSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarClampSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFNStone(on root: SCNNode) {
        if root.childNode(withName: "htDFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarClampSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFNBase(on root: SCNNode) {
        if root.childNode(withName: "htDFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarClampSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
