import SceneKit
import UIKit

/// Soft HT SoftCantHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCantHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKJBlooms(on: root)
        addDKJStems(on: root)
        addDKJLeaves(on: root)
        addDKJBees(on: root)
        addDKJDew(on: root)
        addDKJGrass(on: root)
        addDKJButterfly(on: root)
        addDKJStone(on: root)
        addDKJSoil(on: root)
        addDKJCloth(on: root)
        addDKJBase(on: root)
        addDKJShadow(on: root)
        polishSoftCantHookMossCrestMaterials(on: root)
    }

    private static func addDKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCantHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKJStems(on root: SCNNode) {
        if root.childNode(withName: "htDKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCantHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCantHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKJBees(on root: SCNNode) {
        if root.childNode(withName: "htDKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCantHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKJDew(on root: SCNNode) {
        if root.childNode(withName: "htDKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCantHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCantHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCantHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKJStone(on root: SCNNode) {
        if root.childNode(withName: "htDKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCantHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCantHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCantHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKJBase(on root: SCNNode) {
        if root.childNode(withName: "htDKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCantHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCantHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCantHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
