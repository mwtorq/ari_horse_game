import SceneKit
import UIKit

/// Soft HT SoftDovekieNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDovekieNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLYBlooms(on: root)
        addBLYStems(on: root)
        addBLYLeaves(on: root)
        addBLYBees(on: root)
        addBLYDew(on: root)
        addBLYGrass(on: root)
        addBLYButterfly(on: root)
        addBLYStone(on: root)
        addBLYSoil(on: root)
        addBLYCloth(on: root)
        addBLYBase(on: root)
        addBLYShadow(on: root)
        polishSoftDovekieNestMossCrestMaterials(on: root)
    }

    private static func addBLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDovekieNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLYStems(on root: SCNNode) {
        if root.childNode(withName: "htBLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDovekieNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDovekieNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLYBees(on root: SCNNode) {
        if root.childNode(withName: "htBLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDovekieNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLYDew(on root: SCNNode) {
        if root.childNode(withName: "htBLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDovekieNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDovekieNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDovekieNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLYStone(on root: SCNNode) {
        if root.childNode(withName: "htBLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDovekieNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDovekieNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDovekieNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLYBase(on root: SCNNode) {
        if root.childNode(withName: "htBLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDovekieNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDovekieNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDovekieNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
