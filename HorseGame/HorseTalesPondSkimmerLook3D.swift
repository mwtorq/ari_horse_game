import SceneKit
import UIKit

/// Soft HT PondSkimmer accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPondSkimmerLook3D {

    static func applyAll(on root: SCNNode) {
        addPskBlooms(on: root)
        addPskStems(on: root)
        addPskLeaves(on: root)
        addPskBees(on: root)
        addPskDew(on: root)
        addPskGrass(on: root)
        addPskButterfly(on: root)
        addPskStone(on: root)
        addPskSoil(on: root)
        addPskCloth(on: root)
        addPskBase(on: root)
        addPskShadow(on: root)
        polishPondSkimmerMaterials(on: root)
    }

    private static func addPskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.pondSkimmerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.07, p.z + 0.75 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPskStems(on root: SCNNode) {
        if root.childNode(withName: "htPskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.pondSkimmerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.03, p.z + 0.75 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.pondSkimmerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.39999999999999997 + Float(i) * 0.12, 0.1, p.z + 0.7)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPskBees(on root: SCNNode) {
        if root.childNode(withName: "htPskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.pondSkimmerBee(index: i)
            b.position = SCNVector3(p.x + -0.24999999999999997 + Float(i) * 0.12, 0.15, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPskDew(on root: SCNNode) {
        if root.childNode(withName: "htPskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.pondSkimmerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.04, p.z + 0.8)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPskGrass(on root: SCNNode) {
        if root.childNode(withName: "htPskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.pondSkimmerGrass(index: i)
            g.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.1, 0.09000000000000001, p.z + 0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.pondSkimmerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.2, 0.21, p.z + 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPskStone(on root: SCNNode) {
        if root.childNode(withName: "htPskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.pondSkimmerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.9)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPskSoil(on root: SCNNode) {
        if root.childNode(withName: "htPskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.pondSkimmerSoil()
        so.position = SCNVector3(p.x + -0.19999999999999998, 0.03, p.z + 0.8)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPskCloth(on root: SCNNode) {
        if root.childNode(withName: "htPskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.pondSkimmerCloth()
        c.position = SCNVector3(p.x + -0.19999999999999998, 0.04, p.z + 0.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPskBase(on root: SCNNode) {
        if root.childNode(withName: "htPskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.pondSkimmerBase()
        b.position = SCNVector3(p.x + -0.19999999999999998, 0.01, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPskShadow(on root: SCNNode) {
        if root.childNode(withName: "htPskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPskShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.pondSkimmerShadow()
        sh.position = SCNVector3(p.x + -0.19999999999999998, 0.005, p.z + 0.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPondSkimmerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
