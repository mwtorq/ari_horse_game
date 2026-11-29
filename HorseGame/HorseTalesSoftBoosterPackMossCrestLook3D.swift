import SceneKit
import UIKit

/// Soft HT SoftBoosterPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoosterPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDJBlooms(on: root)
        addEDJStems(on: root)
        addEDJLeaves(on: root)
        addEDJBees(on: root)
        addEDJDew(on: root)
        addEDJGrass(on: root)
        addEDJButterfly(on: root)
        addEDJStone(on: root)
        addEDJSoil(on: root)
        addEDJCloth(on: root)
        addEDJBase(on: root)
        addEDJShadow(on: root)
        polishSoftBoosterPackMossCrestMaterials(on: root)
    }

    private static func addEDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoosterPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDJStems(on root: SCNNode) {
        if root.childNode(withName: "htEDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoosterPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoosterPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDJBees(on root: SCNNode) {
        if root.childNode(withName: "htEDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoosterPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDJDew(on root: SCNNode) {
        if root.childNode(withName: "htEDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoosterPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoosterPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoosterPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDJStone(on root: SCNNode) {
        if root.childNode(withName: "htEDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoosterPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBoosterPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBoosterPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDJBase(on root: SCNNode) {
        if root.childNode(withName: "htEDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBoosterPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBoosterPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoosterPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
