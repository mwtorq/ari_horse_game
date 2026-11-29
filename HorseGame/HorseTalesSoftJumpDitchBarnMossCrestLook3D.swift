import SceneKit
import UIKit

/// Soft HT SoftJumpDitchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpDitchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEJBlooms(on: root)
        addHEJStems(on: root)
        addHEJLeaves(on: root)
        addHEJBees(on: root)
        addHEJDew(on: root)
        addHEJGrass(on: root)
        addHEJButterfly(on: root)
        addHEJStone(on: root)
        addHEJSoil(on: root)
        addHEJCloth(on: root)
        addHEJBase(on: root)
        addHEJShadow(on: root)
        polishSoftJumpDitchBarnMossCrestMaterials(on: root)
    }

    private static func addHEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpDitchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEJStems(on root: SCNNode) {
        if root.childNode(withName: "htHEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpDitchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpDitchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEJBees(on root: SCNNode) {
        if root.childNode(withName: "htHEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpDitchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEJDew(on root: SCNNode) {
        if root.childNode(withName: "htHEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpDitchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpDitchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpDitchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEJStone(on root: SCNNode) {
        if root.childNode(withName: "htHEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpDitchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpDitchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpDitchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEJBase(on root: SCNNode) {
        if root.childNode(withName: "htHEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpDitchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpDitchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpDitchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
