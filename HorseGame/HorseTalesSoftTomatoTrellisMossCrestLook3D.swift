import SceneKit
import UIKit

/// Soft HT SoftTomatoTrellisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTomatoTrellisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPJBlooms(on: root)
        addAPJStems(on: root)
        addAPJLeaves(on: root)
        addAPJBees(on: root)
        addAPJDew(on: root)
        addAPJGrass(on: root)
        addAPJButterfly(on: root)
        addAPJStone(on: root)
        addAPJSoil(on: root)
        addAPJCloth(on: root)
        addAPJBase(on: root)
        addAPJShadow(on: root)
        polishSoftTomatoTrellisMossCrestMaterials(on: root)
    }

    private static func addAPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTomatoTrellisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPJStems(on root: SCNNode) {
        if root.childNode(withName: "htAPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTomatoTrellisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTomatoTrellisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPJBees(on root: SCNNode) {
        if root.childNode(withName: "htAPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTomatoTrellisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPJDew(on root: SCNNode) {
        if root.childNode(withName: "htAPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTomatoTrellisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTomatoTrellisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTomatoTrellisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPJStone(on root: SCNNode) {
        if root.childNode(withName: "htAPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTomatoTrellisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTomatoTrellisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTomatoTrellisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPJBase(on root: SCNNode) {
        if root.childNode(withName: "htAPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTomatoTrellisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTomatoTrellisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTomatoTrellisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
