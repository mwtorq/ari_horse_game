import SceneKit
import UIKit

/// Soft HT SoftDryerFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryerFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJJBlooms(on: root)
        addEJJStems(on: root)
        addEJJLeaves(on: root)
        addEJJBees(on: root)
        addEJJDew(on: root)
        addEJJGrass(on: root)
        addEJJButterfly(on: root)
        addEJJStone(on: root)
        addEJJSoil(on: root)
        addEJJCloth(on: root)
        addEJJBase(on: root)
        addEJJShadow(on: root)
        polishSoftDryerFilterMossCrestMaterials(on: root)
    }

    private static func addEJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryerFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJJStems(on root: SCNNode) {
        if root.childNode(withName: "htEJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryerFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryerFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJJBees(on root: SCNNode) {
        if root.childNode(withName: "htEJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryerFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJJDew(on root: SCNNode) {
        if root.childNode(withName: "htEJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryerFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryerFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryerFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJJStone(on root: SCNNode) {
        if root.childNode(withName: "htEJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryerFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryerFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryerFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJJBase(on root: SCNNode) {
        if root.childNode(withName: "htEJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryerFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryerFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryerFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
