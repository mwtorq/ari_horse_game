import SceneKit
import UIKit

/// Soft HT SoftCrestShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVJBlooms(on: root)
        addJVJStems(on: root)
        addJVJLeaves(on: root)
        addJVJBees(on: root)
        addJVJDew(on: root)
        addJVJGrass(on: root)
        addJVJButterfly(on: root)
        addJVJStone(on: root)
        addJVJSoil(on: root)
        addJVJCloth(on: root)
        addJVJBase(on: root)
        addJVJShadow(on: root)
        polishSoftCrestShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVJStems(on root: SCNNode) {
        if root.childNode(withName: "htJVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVJBees(on root: SCNNode) {
        if root.childNode(withName: "htJVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVJDew(on root: SCNNode) {
        if root.childNode(withName: "htJVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVJStone(on root: SCNNode) {
        if root.childNode(withName: "htJVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVJBase(on root: SCNNode) {
        if root.childNode(withName: "htJVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
