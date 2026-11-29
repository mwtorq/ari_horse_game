import SceneKit
import UIKit

/// Soft HT SoftDetomidineVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDetomidineVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHJBlooms(on: root)
        addGHJStems(on: root)
        addGHJLeaves(on: root)
        addGHJBees(on: root)
        addGHJDew(on: root)
        addGHJGrass(on: root)
        addGHJButterfly(on: root)
        addGHJStone(on: root)
        addGHJSoil(on: root)
        addGHJCloth(on: root)
        addGHJBase(on: root)
        addGHJShadow(on: root)
        polishSoftDetomidineVialMossCrestMaterials(on: root)
    }

    private static func addGHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDetomidineVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHJStems(on root: SCNNode) {
        if root.childNode(withName: "htGHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDetomidineVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDetomidineVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHJBees(on root: SCNNode) {
        if root.childNode(withName: "htGHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDetomidineVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHJDew(on root: SCNNode) {
        if root.childNode(withName: "htGHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDetomidineVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDetomidineVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDetomidineVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHJStone(on root: SCNNode) {
        if root.childNode(withName: "htGHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDetomidineVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetomidineVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetomidineVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHJBase(on root: SCNNode) {
        if root.childNode(withName: "htGHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetomidineVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetomidineVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDetomidineVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
