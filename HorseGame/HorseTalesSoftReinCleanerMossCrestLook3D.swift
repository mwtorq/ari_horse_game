import SceneKit
import UIKit

/// Soft HT SoftReinCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFJBlooms(on: root)
        addBFJStems(on: root)
        addBFJLeaves(on: root)
        addBFJBees(on: root)
        addBFJDew(on: root)
        addBFJGrass(on: root)
        addBFJButterfly(on: root)
        addBFJStone(on: root)
        addBFJSoil(on: root)
        addBFJCloth(on: root)
        addBFJBase(on: root)
        addBFJShadow(on: root)
        polishSoftReinCleanerMossCrestMaterials(on: root)
    }

    private static func addBFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFJStems(on root: SCNNode) {
        if root.childNode(withName: "htBFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFJBees(on root: SCNNode) {
        if root.childNode(withName: "htBFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFJDew(on root: SCNNode) {
        if root.childNode(withName: "htBFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFJStone(on root: SCNNode) {
        if root.childNode(withName: "htBFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFJBase(on root: SCNNode) {
        if root.childNode(withName: "htBFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
