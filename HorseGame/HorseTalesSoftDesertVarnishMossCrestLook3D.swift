import SceneKit
import UIKit

/// Soft HT SoftDesertVarnishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDesertVarnishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVieBlooms(on: root)
        addVieStems(on: root)
        addVieLeaves(on: root)
        addVieBees(on: root)
        addVieDew(on: root)
        addVieGrass(on: root)
        addVieButterfly(on: root)
        addVieStone(on: root)
        addVieSoil(on: root)
        addVieCloth(on: root)
        addVieBase(on: root)
        addVieShadow(on: root)
        polishSoftDesertVarnishMossCrestMaterials(on: root)
    }

    private static func addVieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDesertVarnishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVieStems(on root: SCNNode) {
        if root.childNode(withName: "htVieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDesertVarnishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDesertVarnishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVieBees(on root: SCNNode) {
        if root.childNode(withName: "htVieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDesertVarnishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVieDew(on root: SCNNode) {
        if root.childNode(withName: "htVieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDesertVarnishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVieGrass(on root: SCNNode) {
        if root.childNode(withName: "htVieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDesertVarnishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDesertVarnishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVieStone(on root: SCNNode) {
        if root.childNode(withName: "htVieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDesertVarnishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVieSoil(on root: SCNNode) {
        if root.childNode(withName: "htVieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertVarnishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVieCloth(on root: SCNNode) {
        if root.childNode(withName: "htVieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertVarnishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVieBase(on root: SCNNode) {
        if root.childNode(withName: "htVieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertVarnishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVieShadow(on root: SCNNode) {
        if root.childNode(withName: "htVieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVieShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertVarnishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDesertVarnishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
