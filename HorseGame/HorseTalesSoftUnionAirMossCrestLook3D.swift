import SceneKit
import UIKit

/// Soft HT SoftUnionAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUnionAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENBBlooms(on: root)
        addENBStems(on: root)
        addENBLeaves(on: root)
        addENBBees(on: root)
        addENBDew(on: root)
        addENBGrass(on: root)
        addENBButterfly(on: root)
        addENBStone(on: root)
        addENBSoil(on: root)
        addENBCloth(on: root)
        addENBBase(on: root)
        addENBShadow(on: root)
        polishSoftUnionAirMossCrestMaterials(on: root)
    }

    private static func addENBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softUnionAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENBStems(on root: SCNNode) {
        if root.childNode(withName: "htENBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softUnionAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softUnionAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENBBees(on root: SCNNode) {
        if root.childNode(withName: "htENBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softUnionAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENBDew(on root: SCNNode) {
        if root.childNode(withName: "htENBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softUnionAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENBGrass(on root: SCNNode) {
        if root.childNode(withName: "htENBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softUnionAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softUnionAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENBStone(on root: SCNNode) {
        if root.childNode(withName: "htENBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softUnionAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENBSoil(on root: SCNNode) {
        if root.childNode(withName: "htENBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUnionAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENBCloth(on root: SCNNode) {
        if root.childNode(withName: "htENBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUnionAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENBBase(on root: SCNNode) {
        if root.childNode(withName: "htENBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUnionAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENBShadow(on root: SCNNode) {
        if root.childNode(withName: "htENBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softUnionAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUnionAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
