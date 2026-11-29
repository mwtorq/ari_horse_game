import SceneKit
import UIKit

/// Soft HT SoftFlapDiscMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlapDiscMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJJBlooms(on: root)
        addDJJStems(on: root)
        addDJJLeaves(on: root)
        addDJJBees(on: root)
        addDJJDew(on: root)
        addDJJGrass(on: root)
        addDJJButterfly(on: root)
        addDJJStone(on: root)
        addDJJSoil(on: root)
        addDJJCloth(on: root)
        addDJJBase(on: root)
        addDJJShadow(on: root)
        polishSoftFlapDiscMossCrestMaterials(on: root)
    }

    private static func addDJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlapDiscMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJJStems(on root: SCNNode) {
        if root.childNode(withName: "htDJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlapDiscMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlapDiscMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJJBees(on root: SCNNode) {
        if root.childNode(withName: "htDJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlapDiscMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJJDew(on root: SCNNode) {
        if root.childNode(withName: "htDJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlapDiscMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlapDiscMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlapDiscMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJJStone(on root: SCNNode) {
        if root.childNode(withName: "htDJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlapDiscMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlapDiscMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlapDiscMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJJBase(on root: SCNNode) {
        if root.childNode(withName: "htDJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlapDiscMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlapDiscMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlapDiscMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
