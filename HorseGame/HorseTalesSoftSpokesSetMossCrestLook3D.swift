import SceneKit
import UIKit

/// Soft HT SoftSpokesSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpokesSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWJBlooms(on: root)
        addBWJStems(on: root)
        addBWJLeaves(on: root)
        addBWJBees(on: root)
        addBWJDew(on: root)
        addBWJGrass(on: root)
        addBWJButterfly(on: root)
        addBWJStone(on: root)
        addBWJSoil(on: root)
        addBWJCloth(on: root)
        addBWJBase(on: root)
        addBWJShadow(on: root)
        polishSoftSpokesSetMossCrestMaterials(on: root)
    }

    private static func addBWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpokesSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWJStems(on root: SCNNode) {
        if root.childNode(withName: "htBWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpokesSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpokesSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWJBees(on root: SCNNode) {
        if root.childNode(withName: "htBWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpokesSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWJDew(on root: SCNNode) {
        if root.childNode(withName: "htBWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpokesSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpokesSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpokesSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWJStone(on root: SCNNode) {
        if root.childNode(withName: "htBWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpokesSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpokesSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpokesSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWJBase(on root: SCNNode) {
        if root.childNode(withName: "htBWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpokesSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpokesSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpokesSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
