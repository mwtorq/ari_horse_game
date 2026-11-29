import SceneKit
import UIKit

/// Soft HT SoftAlcoholWipeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlcoholWipeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDJBlooms(on: root)
        addGDJStems(on: root)
        addGDJLeaves(on: root)
        addGDJBees(on: root)
        addGDJDew(on: root)
        addGDJGrass(on: root)
        addGDJButterfly(on: root)
        addGDJStone(on: root)
        addGDJSoil(on: root)
        addGDJCloth(on: root)
        addGDJBase(on: root)
        addGDJShadow(on: root)
        polishSoftAlcoholWipeBarnMossCrestMaterials(on: root)
    }

    private static func addGDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlcoholWipeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDJStems(on root: SCNNode) {
        if root.childNode(withName: "htGDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlcoholWipeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlcoholWipeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDJBees(on root: SCNNode) {
        if root.childNode(withName: "htGDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlcoholWipeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDJDew(on root: SCNNode) {
        if root.childNode(withName: "htGDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlcoholWipeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlcoholWipeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlcoholWipeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDJStone(on root: SCNNode) {
        if root.childNode(withName: "htGDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlcoholWipeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlcoholWipeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlcoholWipeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDJBase(on root: SCNNode) {
        if root.childNode(withName: "htGDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlcoholWipeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAlcoholWipeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlcoholWipeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
