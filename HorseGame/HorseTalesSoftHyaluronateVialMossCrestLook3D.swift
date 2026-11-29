import SceneKit
import UIKit

/// Soft HT SoftHyaluronateVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyaluronateVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHVBlooms(on: root)
        addGHVStems(on: root)
        addGHVLeaves(on: root)
        addGHVBees(on: root)
        addGHVDew(on: root)
        addGHVGrass(on: root)
        addGHVButterfly(on: root)
        addGHVStone(on: root)
        addGHVSoil(on: root)
        addGHVCloth(on: root)
        addGHVBase(on: root)
        addGHVShadow(on: root)
        polishSoftHyaluronateVialMossCrestMaterials(on: root)
    }

    private static func addGHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyaluronateVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHVStems(on root: SCNNode) {
        if root.childNode(withName: "htGHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyaluronateVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyaluronateVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHVBees(on root: SCNNode) {
        if root.childNode(withName: "htGHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyaluronateVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHVDew(on root: SCNNode) {
        if root.childNode(withName: "htGHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyaluronateVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyaluronateVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyaluronateVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHVStone(on root: SCNNode) {
        if root.childNode(withName: "htGHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyaluronateVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyaluronateVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyaluronateVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHVBase(on root: SCNNode) {
        if root.childNode(withName: "htGHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyaluronateVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHyaluronateVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyaluronateVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
