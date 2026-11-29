import SceneKit
import UIKit

/// Soft HT SoftJumpComboBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpComboBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEHBlooms(on: root)
        addHEHStems(on: root)
        addHEHLeaves(on: root)
        addHEHBees(on: root)
        addHEHDew(on: root)
        addHEHGrass(on: root)
        addHEHButterfly(on: root)
        addHEHStone(on: root)
        addHEHSoil(on: root)
        addHEHCloth(on: root)
        addHEHBase(on: root)
        addHEHShadow(on: root)
        polishSoftJumpComboBarnMossCrestMaterials(on: root)
    }

    private static func addHEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpComboBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEHStems(on root: SCNNode) {
        if root.childNode(withName: "htHEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpComboBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpComboBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEHBees(on root: SCNNode) {
        if root.childNode(withName: "htHEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpComboBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEHDew(on root: SCNNode) {
        if root.childNode(withName: "htHEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpComboBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpComboBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpComboBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEHStone(on root: SCNNode) {
        if root.childNode(withName: "htHEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpComboBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpComboBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpComboBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEHBase(on root: SCNNode) {
        if root.childNode(withName: "htHEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpComboBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpComboBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpComboBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
