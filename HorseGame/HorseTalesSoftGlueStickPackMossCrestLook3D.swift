import SceneKit
import UIKit

/// Soft HT SoftGlueStickPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlueStickPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFZBlooms(on: root)
        addDFZStems(on: root)
        addDFZLeaves(on: root)
        addDFZBees(on: root)
        addDFZDew(on: root)
        addDFZGrass(on: root)
        addDFZButterfly(on: root)
        addDFZStone(on: root)
        addDFZSoil(on: root)
        addDFZCloth(on: root)
        addDFZBase(on: root)
        addDFZShadow(on: root)
        polishSoftGlueStickPackMossCrestMaterials(on: root)
    }

    private static func addDFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlueStickPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFZStems(on root: SCNNode) {
        if root.childNode(withName: "htDFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlueStickPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlueStickPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFZBees(on root: SCNNode) {
        if root.childNode(withName: "htDFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlueStickPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFZDew(on root: SCNNode) {
        if root.childNode(withName: "htDFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlueStickPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlueStickPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlueStickPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFZStone(on root: SCNNode) {
        if root.childNode(withName: "htDFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlueStickPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueStickPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueStickPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFZBase(on root: SCNNode) {
        if root.childNode(withName: "htDFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueStickPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueStickPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlueStickPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
