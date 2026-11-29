import SceneKit
import UIKit

/// Soft HT SoftAnemoneBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnemoneBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmlBlooms(on: root)
        addGmlStems(on: root)
        addGmlLeaves(on: root)
        addGmlBees(on: root)
        addGmlDew(on: root)
        addGmlGrass(on: root)
        addGmlButterfly(on: root)
        addGmlStone(on: root)
        addGmlSoil(on: root)
        addGmlCloth(on: root)
        addGmlBase(on: root)
        addGmlShadow(on: root)
        polishSoftAnemoneBedMossCrestMaterials(on: root)
    }

    private static func addGmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnemoneBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmlStems(on root: SCNNode) {
        if root.childNode(withName: "htGmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnemoneBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnemoneBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmlBees(on root: SCNNode) {
        if root.childNode(withName: "htGmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnemoneBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmlDew(on root: SCNNode) {
        if root.childNode(withName: "htGmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnemoneBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnemoneBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnemoneBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmlStone(on root: SCNNode) {
        if root.childNode(withName: "htGmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnemoneBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnemoneBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnemoneBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmlBase(on root: SCNNode) {
        if root.childNode(withName: "htGmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnemoneBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmlShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnemoneBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnemoneBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
