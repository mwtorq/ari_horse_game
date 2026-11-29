import SceneKit
import UIKit

/// Soft HT SoftSideReinSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideReinSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVJBlooms(on: root)
        addBVJStems(on: root)
        addBVJLeaves(on: root)
        addBVJBees(on: root)
        addBVJDew(on: root)
        addBVJGrass(on: root)
        addBVJButterfly(on: root)
        addBVJStone(on: root)
        addBVJSoil(on: root)
        addBVJCloth(on: root)
        addBVJBase(on: root)
        addBVJShadow(on: root)
        polishSoftSideReinSetMossCrestMaterials(on: root)
    }

    private static func addBVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideReinSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVJStems(on root: SCNNode) {
        if root.childNode(withName: "htBVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideReinSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideReinSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVJBees(on root: SCNNode) {
        if root.childNode(withName: "htBVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideReinSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVJDew(on root: SCNNode) {
        if root.childNode(withName: "htBVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideReinSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideReinSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideReinSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVJStone(on root: SCNNode) {
        if root.childNode(withName: "htBVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideReinSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVJBase(on root: SCNNode) {
        if root.childNode(withName: "htBVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSideReinSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideReinSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
