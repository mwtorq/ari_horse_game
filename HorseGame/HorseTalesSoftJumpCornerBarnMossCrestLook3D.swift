import SceneKit
import UIKit

/// Soft HT SoftJumpCornerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpCornerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHETBlooms(on: root)
        addHETStems(on: root)
        addHETLeaves(on: root)
        addHETBees(on: root)
        addHETDew(on: root)
        addHETGrass(on: root)
        addHETButterfly(on: root)
        addHETStone(on: root)
        addHETSoil(on: root)
        addHETCloth(on: root)
        addHETBase(on: root)
        addHETShadow(on: root)
        polishSoftJumpCornerBarnMossCrestMaterials(on: root)
    }

    private static func addHETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpCornerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHETStems(on root: SCNNode) {
        if root.childNode(withName: "htHETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpCornerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpCornerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHETBees(on root: SCNNode) {
        if root.childNode(withName: "htHETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpCornerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHETDew(on root: SCNNode) {
        if root.childNode(withName: "htHETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpCornerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHETGrass(on root: SCNNode) {
        if root.childNode(withName: "htHETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpCornerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpCornerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHETStone(on root: SCNNode) {
        if root.childNode(withName: "htHETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpCornerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHETSoil(on root: SCNNode) {
        if root.childNode(withName: "htHETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCornerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHETCloth(on root: SCNNode) {
        if root.childNode(withName: "htHETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCornerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHETBase(on root: SCNNode) {
        if root.childNode(withName: "htHETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCornerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHETShadow(on root: SCNNode) {
        if root.childNode(withName: "htHETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHETShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCornerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpCornerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
