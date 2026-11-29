import SceneKit
import UIKit

/// Soft HT SoftThermometerAIMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermometerAIMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFJBlooms(on: root)
        addGFJStems(on: root)
        addGFJLeaves(on: root)
        addGFJBees(on: root)
        addGFJDew(on: root)
        addGFJGrass(on: root)
        addGFJButterfly(on: root)
        addGFJStone(on: root)
        addGFJSoil(on: root)
        addGFJCloth(on: root)
        addGFJBase(on: root)
        addGFJShadow(on: root)
        polishSoftThermometerAIMossCrestMaterials(on: root)
    }

    private static func addGFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermometerAIMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFJStems(on root: SCNNode) {
        if root.childNode(withName: "htGFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermometerAIMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermometerAIMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFJBees(on root: SCNNode) {
        if root.childNode(withName: "htGFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermometerAIMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFJDew(on root: SCNNode) {
        if root.childNode(withName: "htGFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermometerAIMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermometerAIMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermometerAIMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFJStone(on root: SCNNode) {
        if root.childNode(withName: "htGFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermometerAIMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermometerAIMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermometerAIMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFJBase(on root: SCNNode) {
        if root.childNode(withName: "htGFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermometerAIMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThermometerAIMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermometerAIMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
