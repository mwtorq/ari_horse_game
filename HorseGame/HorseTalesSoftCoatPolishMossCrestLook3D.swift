import SceneKit
import UIKit

/// Soft HT SoftCoatPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoatPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCJBlooms(on: root)
        addBCJStems(on: root)
        addBCJLeaves(on: root)
        addBCJBees(on: root)
        addBCJDew(on: root)
        addBCJGrass(on: root)
        addBCJButterfly(on: root)
        addBCJStone(on: root)
        addBCJSoil(on: root)
        addBCJCloth(on: root)
        addBCJBase(on: root)
        addBCJShadow(on: root)
        polishSoftCoatPolishMossCrestMaterials(on: root)
    }

    private static func addBCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoatPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCJStems(on root: SCNNode) {
        if root.childNode(withName: "htBCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoatPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoatPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCJBees(on root: SCNNode) {
        if root.childNode(withName: "htBCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoatPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCJDew(on root: SCNNode) {
        if root.childNode(withName: "htBCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoatPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoatPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoatPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCJStone(on root: SCNNode) {
        if root.childNode(withName: "htBCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoatPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoatPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoatPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCJBase(on root: SCNNode) {
        if root.childNode(withName: "htBCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoatPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCoatPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoatPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
