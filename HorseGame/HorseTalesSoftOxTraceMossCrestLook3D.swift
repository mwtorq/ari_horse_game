import SceneKit
import UIKit

/// Soft HT SoftOxTraceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxTraceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZJBlooms(on: root)
        addBZJStems(on: root)
        addBZJLeaves(on: root)
        addBZJBees(on: root)
        addBZJDew(on: root)
        addBZJGrass(on: root)
        addBZJButterfly(on: root)
        addBZJStone(on: root)
        addBZJSoil(on: root)
        addBZJCloth(on: root)
        addBZJBase(on: root)
        addBZJShadow(on: root)
        polishSoftOxTraceMossCrestMaterials(on: root)
    }

    private static func addBZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxTraceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZJStems(on root: SCNNode) {
        if root.childNode(withName: "htBZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxTraceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxTraceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZJBees(on root: SCNNode) {
        if root.childNode(withName: "htBZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxTraceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZJDew(on root: SCNNode) {
        if root.childNode(withName: "htBZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxTraceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxTraceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxTraceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZJStone(on root: SCNNode) {
        if root.childNode(withName: "htBZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxTraceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOxTraceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOxTraceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZJBase(on root: SCNNode) {
        if root.childNode(withName: "htBZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOxTraceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOxTraceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxTraceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
