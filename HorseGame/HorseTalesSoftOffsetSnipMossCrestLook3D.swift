import SceneKit
import UIKit

/// Soft HT SoftOffsetSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOffsetSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVNBlooms(on: root)
        addEVNStems(on: root)
        addEVNLeaves(on: root)
        addEVNBees(on: root)
        addEVNDew(on: root)
        addEVNGrass(on: root)
        addEVNButterfly(on: root)
        addEVNStone(on: root)
        addEVNSoil(on: root)
        addEVNCloth(on: root)
        addEVNBase(on: root)
        addEVNShadow(on: root)
        polishSoftOffsetSnipMossCrestMaterials(on: root)
    }

    private static func addEVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOffsetSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVNStems(on root: SCNNode) {
        if root.childNode(withName: "htEVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOffsetSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOffsetSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVNBees(on root: SCNNode) {
        if root.childNode(withName: "htEVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOffsetSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVNDew(on root: SCNNode) {
        if root.childNode(withName: "htEVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOffsetSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOffsetSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOffsetSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVNStone(on root: SCNNode) {
        if root.childNode(withName: "htEVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOffsetSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOffsetSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOffsetSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVNBase(on root: SCNNode) {
        if root.childNode(withName: "htEVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOffsetSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOffsetSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOffsetSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
