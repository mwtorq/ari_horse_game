import SceneKit
import UIKit

/// Soft HT SoftMarginTrowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarginTrowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGJBlooms(on: root)
        addDGJStems(on: root)
        addDGJLeaves(on: root)
        addDGJBees(on: root)
        addDGJDew(on: root)
        addDGJGrass(on: root)
        addDGJButterfly(on: root)
        addDGJStone(on: root)
        addDGJSoil(on: root)
        addDGJCloth(on: root)
        addDGJBase(on: root)
        addDGJShadow(on: root)
        polishSoftMarginTrowelMossCrestMaterials(on: root)
    }

    private static func addDGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarginTrowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGJStems(on root: SCNNode) {
        if root.childNode(withName: "htDGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarginTrowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarginTrowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGJBees(on root: SCNNode) {
        if root.childNode(withName: "htDGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarginTrowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGJDew(on root: SCNNode) {
        if root.childNode(withName: "htDGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarginTrowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarginTrowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarginTrowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGJStone(on root: SCNNode) {
        if root.childNode(withName: "htDGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarginTrowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarginTrowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarginTrowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGJBase(on root: SCNNode) {
        if root.childNode(withName: "htDGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarginTrowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarginTrowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarginTrowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
