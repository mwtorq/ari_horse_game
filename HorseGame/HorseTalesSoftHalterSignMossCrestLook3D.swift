import SceneKit
import UIKit

/// Soft HT SoftHalterSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSJBlooms(on: root)
        addHSJStems(on: root)
        addHSJLeaves(on: root)
        addHSJBees(on: root)
        addHSJDew(on: root)
        addHSJGrass(on: root)
        addHSJButterfly(on: root)
        addHSJStone(on: root)
        addHSJSoil(on: root)
        addHSJCloth(on: root)
        addHSJBase(on: root)
        addHSJShadow(on: root)
        polishSoftHalterSignMossCrestMaterials(on: root)
    }

    private static func addHSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSJStems(on root: SCNNode) {
        if root.childNode(withName: "htHSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSJBees(on root: SCNNode) {
        if root.childNode(withName: "htHSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSJDew(on root: SCNNode) {
        if root.childNode(withName: "htHSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSJStone(on root: SCNNode) {
        if root.childNode(withName: "htHSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSJBase(on root: SCNNode) {
        if root.childNode(withName: "htHSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
