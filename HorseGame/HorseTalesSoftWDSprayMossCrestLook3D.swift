import SceneKit
import UIKit

/// Soft HT SoftWDSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWDSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTJBlooms(on: root)
        addCTJStems(on: root)
        addCTJLeaves(on: root)
        addCTJBees(on: root)
        addCTJDew(on: root)
        addCTJGrass(on: root)
        addCTJButterfly(on: root)
        addCTJStone(on: root)
        addCTJSoil(on: root)
        addCTJCloth(on: root)
        addCTJBase(on: root)
        addCTJShadow(on: root)
        polishSoftWDSprayMossCrestMaterials(on: root)
    }

    private static func addCTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWDSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTJStems(on root: SCNNode) {
        if root.childNode(withName: "htCTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWDSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWDSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTJBees(on root: SCNNode) {
        if root.childNode(withName: "htCTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWDSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTJDew(on root: SCNNode) {
        if root.childNode(withName: "htCTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWDSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWDSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWDSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTJStone(on root: SCNNode) {
        if root.childNode(withName: "htCTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWDSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWDSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWDSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTJBase(on root: SCNNode) {
        if root.childNode(withName: "htCTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWDSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWDSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWDSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
