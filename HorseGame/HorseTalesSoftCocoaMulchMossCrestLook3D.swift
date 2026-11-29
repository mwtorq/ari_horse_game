import SceneKit
import UIKit

/// Soft HT SoftCocoaMulchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCocoaMulchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOMBlooms(on: root)
        addDOMStems(on: root)
        addDOMLeaves(on: root)
        addDOMBees(on: root)
        addDOMDew(on: root)
        addDOMGrass(on: root)
        addDOMButterfly(on: root)
        addDOMStone(on: root)
        addDOMSoil(on: root)
        addDOMCloth(on: root)
        addDOMBase(on: root)
        addDOMShadow(on: root)
        polishSoftCocoaMulchMossCrestMaterials(on: root)
    }

    private static func addDOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCocoaMulchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOMStems(on root: SCNNode) {
        if root.childNode(withName: "htDOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCocoaMulchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCocoaMulchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOMBees(on root: SCNNode) {
        if root.childNode(withName: "htDOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCocoaMulchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOMDew(on root: SCNNode) {
        if root.childNode(withName: "htDOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCocoaMulchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCocoaMulchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCocoaMulchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOMStone(on root: SCNNode) {
        if root.childNode(withName: "htDOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCocoaMulchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoaMulchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoaMulchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOMBase(on root: SCNNode) {
        if root.childNode(withName: "htDOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoaMulchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCocoaMulchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCocoaMulchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
