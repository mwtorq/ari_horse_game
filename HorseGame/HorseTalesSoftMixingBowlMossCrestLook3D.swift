import SceneKit
import UIKit

/// Soft HT SoftMixingBowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMixingBowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVJBlooms(on: root)
        addDVJStems(on: root)
        addDVJLeaves(on: root)
        addDVJBees(on: root)
        addDVJDew(on: root)
        addDVJGrass(on: root)
        addDVJButterfly(on: root)
        addDVJStone(on: root)
        addDVJSoil(on: root)
        addDVJCloth(on: root)
        addDVJBase(on: root)
        addDVJShadow(on: root)
        polishSoftMixingBowlMossCrestMaterials(on: root)
    }

    private static func addDVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMixingBowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVJStems(on root: SCNNode) {
        if root.childNode(withName: "htDVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMixingBowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMixingBowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVJBees(on root: SCNNode) {
        if root.childNode(withName: "htDVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMixingBowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVJDew(on root: SCNNode) {
        if root.childNode(withName: "htDVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMixingBowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMixingBowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMixingBowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVJStone(on root: SCNNode) {
        if root.childNode(withName: "htDVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMixingBowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingBowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingBowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVJBase(on root: SCNNode) {
        if root.childNode(withName: "htDVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingBowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMixingBowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMixingBowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
