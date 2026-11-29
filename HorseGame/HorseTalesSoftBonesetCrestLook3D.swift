import SceneKit
import UIKit

/// Soft HT SoftBonesetCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBonesetCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBocBlooms(on: root)
        addBocStems(on: root)
        addBocLeaves(on: root)
        addBocBees(on: root)
        addBocDew(on: root)
        addBocGrass(on: root)
        addBocButterfly(on: root)
        addBocStone(on: root)
        addBocSoil(on: root)
        addBocCloth(on: root)
        addBocBase(on: root)
        addBocShadow(on: root)
        polishSoftBonesetCrestMaterials(on: root)
    }

    private static func addBocBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBocBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBonesetCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBocStems(on root: SCNNode) {
        if root.childNode(withName: "htBocStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBonesetCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBocLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBocLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBonesetCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBocBees(on root: SCNNode) {
        if root.childNode(withName: "htBocBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBonesetCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBocDew(on root: SCNNode) {
        if root.childNode(withName: "htBocDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBonesetCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBocGrass(on root: SCNNode) {
        if root.childNode(withName: "htBocGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBonesetCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBocButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBocButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBonesetCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBocStone(on root: SCNNode) {
        if root.childNode(withName: "htBocStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBonesetCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBocSoil(on root: SCNNode) {
        if root.childNode(withName: "htBocSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBonesetCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBocCloth(on root: SCNNode) {
        if root.childNode(withName: "htBocCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBonesetCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBocBase(on root: SCNNode) {
        if root.childNode(withName: "htBocBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBonesetCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBocShadow(on root: SCNNode) {
        if root.childNode(withName: "htBocShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBocShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBonesetCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBonesetCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
