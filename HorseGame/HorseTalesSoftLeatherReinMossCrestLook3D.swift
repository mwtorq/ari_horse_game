import SceneKit
import UIKit

/// Soft HT SoftLeatherReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXJBlooms(on: root)
        addAXJStems(on: root)
        addAXJLeaves(on: root)
        addAXJBees(on: root)
        addAXJDew(on: root)
        addAXJGrass(on: root)
        addAXJButterfly(on: root)
        addAXJStone(on: root)
        addAXJSoil(on: root)
        addAXJCloth(on: root)
        addAXJBase(on: root)
        addAXJShadow(on: root)
        polishSoftLeatherReinMossCrestMaterials(on: root)
    }

    private static func addAXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXJStems(on root: SCNNode) {
        if root.childNode(withName: "htAXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXJBees(on root: SCNNode) {
        if root.childNode(withName: "htAXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXJDew(on root: SCNNode) {
        if root.childNode(withName: "htAXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXJStone(on root: SCNNode) {
        if root.childNode(withName: "htAXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeatherReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeatherReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXJBase(on root: SCNNode) {
        if root.childNode(withName: "htAXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeatherReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeatherReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
