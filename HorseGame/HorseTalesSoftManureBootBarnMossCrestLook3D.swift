import SceneKit
import UIKit

/// Soft HT SoftManureBootBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureBootBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYJBlooms(on: root)
        addGYJStems(on: root)
        addGYJLeaves(on: root)
        addGYJBees(on: root)
        addGYJDew(on: root)
        addGYJGrass(on: root)
        addGYJButterfly(on: root)
        addGYJStone(on: root)
        addGYJSoil(on: root)
        addGYJCloth(on: root)
        addGYJBase(on: root)
        addGYJShadow(on: root)
        polishSoftManureBootBarnMossCrestMaterials(on: root)
    }

    private static func addGYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureBootBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYJStems(on root: SCNNode) {
        if root.childNode(withName: "htGYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureBootBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureBootBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYJBees(on root: SCNNode) {
        if root.childNode(withName: "htGYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureBootBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYJDew(on root: SCNNode) {
        if root.childNode(withName: "htGYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureBootBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureBootBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureBootBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYJStone(on root: SCNNode) {
        if root.childNode(withName: "htGYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureBootBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureBootBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureBootBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYJBase(on root: SCNNode) {
        if root.childNode(withName: "htGYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureBootBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureBootBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureBootBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
