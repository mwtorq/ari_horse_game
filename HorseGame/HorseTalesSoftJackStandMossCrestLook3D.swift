import SceneKit
import UIKit

/// Soft HT SoftJackStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJackStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECJBlooms(on: root)
        addECJStems(on: root)
        addECJLeaves(on: root)
        addECJBees(on: root)
        addECJDew(on: root)
        addECJGrass(on: root)
        addECJButterfly(on: root)
        addECJStone(on: root)
        addECJSoil(on: root)
        addECJCloth(on: root)
        addECJBase(on: root)
        addECJShadow(on: root)
        polishSoftJackStandMossCrestMaterials(on: root)
    }

    private static func addECJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJackStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECJStems(on root: SCNNode) {
        if root.childNode(withName: "htECJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJackStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJackStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECJBees(on root: SCNNode) {
        if root.childNode(withName: "htECJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJackStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECJDew(on root: SCNNode) {
        if root.childNode(withName: "htECJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJackStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECJGrass(on root: SCNNode) {
        if root.childNode(withName: "htECJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJackStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJackStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECJStone(on root: SCNNode) {
        if root.childNode(withName: "htECJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJackStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECJSoil(on root: SCNNode) {
        if root.childNode(withName: "htECJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJackStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECJCloth(on root: SCNNode) {
        if root.childNode(withName: "htECJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJackStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECJBase(on root: SCNNode) {
        if root.childNode(withName: "htECJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJackStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECJShadow(on root: SCNNode) {
        if root.childNode(withName: "htECJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJackStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJackStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
