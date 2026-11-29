import SceneKit
import UIKit

/// Soft HT SoftTrinidadScorpionCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrinidadScorpionCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTsdBlooms(on: root)
        addTsdStems(on: root)
        addTsdLeaves(on: root)
        addTsdBees(on: root)
        addTsdDew(on: root)
        addTsdGrass(on: root)
        addTsdButterfly(on: root)
        addTsdStone(on: root)
        addTsdSoil(on: root)
        addTsdCloth(on: root)
        addTsdBase(on: root)
        addTsdShadow(on: root)
        polishSoftTrinidadScorpionCrestMaterials(on: root)
    }

    private static func addTsdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTsdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrinidadScorpionCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsdStems(on root: SCNNode) {
        if root.childNode(withName: "htTsdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrinidadScorpionCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTsdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrinidadScorpionCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTsdBees(on root: SCNNode) {
        if root.childNode(withName: "htTsdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrinidadScorpionCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsdDew(on root: SCNNode) {
        if root.childNode(withName: "htTsdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrinidadScorpionCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTsdGrass(on root: SCNNode) {
        if root.childNode(withName: "htTsdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrinidadScorpionCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTsdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTsdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrinidadScorpionCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsdStone(on root: SCNNode) {
        if root.childNode(withName: "htTsdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrinidadScorpionCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsdSoil(on root: SCNNode) {
        if root.childNode(withName: "htTsdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrinidadScorpionCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsdCloth(on root: SCNNode) {
        if root.childNode(withName: "htTsdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrinidadScorpionCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsdBase(on root: SCNNode) {
        if root.childNode(withName: "htTsdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrinidadScorpionCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsdShadow(on root: SCNNode) {
        if root.childNode(withName: "htTsdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsdShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrinidadScorpionCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrinidadScorpionCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
