import SceneKit
import UIKit

/// Soft HT SoftDitchJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDitchJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZBBlooms(on: root)
        addAZBStems(on: root)
        addAZBLeaves(on: root)
        addAZBBees(on: root)
        addAZBDew(on: root)
        addAZBGrass(on: root)
        addAZBButterfly(on: root)
        addAZBStone(on: root)
        addAZBSoil(on: root)
        addAZBCloth(on: root)
        addAZBBase(on: root)
        addAZBShadow(on: root)
        polishSoftDitchJumpMossCrestMaterials(on: root)
    }

    private static func addAZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDitchJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZBStems(on root: SCNNode) {
        if root.childNode(withName: "htAZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDitchJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDitchJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZBBees(on root: SCNNode) {
        if root.childNode(withName: "htAZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDitchJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZBDew(on root: SCNNode) {
        if root.childNode(withName: "htAZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDitchJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDitchJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDitchJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZBStone(on root: SCNNode) {
        if root.childNode(withName: "htAZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDitchJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZBBase(on root: SCNNode) {
        if root.childNode(withName: "htAZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDitchJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
