import SceneKit
import UIKit

/// Soft HT SoftDominoTenonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDominoTenonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFJBlooms(on: root)
        addDFJStems(on: root)
        addDFJLeaves(on: root)
        addDFJBees(on: root)
        addDFJDew(on: root)
        addDFJGrass(on: root)
        addDFJButterfly(on: root)
        addDFJStone(on: root)
        addDFJSoil(on: root)
        addDFJCloth(on: root)
        addDFJBase(on: root)
        addDFJShadow(on: root)
        polishSoftDominoTenonMossCrestMaterials(on: root)
    }

    private static func addDFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDominoTenonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFJStems(on root: SCNNode) {
        if root.childNode(withName: "htDFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDominoTenonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDominoTenonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFJBees(on root: SCNNode) {
        if root.childNode(withName: "htDFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDominoTenonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFJDew(on root: SCNNode) {
        if root.childNode(withName: "htDFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDominoTenonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDominoTenonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDominoTenonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFJStone(on root: SCNNode) {
        if root.childNode(withName: "htDFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDominoTenonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDominoTenonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDominoTenonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFJBase(on root: SCNNode) {
        if root.childNode(withName: "htDFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDominoTenonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDominoTenonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDominoTenonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
