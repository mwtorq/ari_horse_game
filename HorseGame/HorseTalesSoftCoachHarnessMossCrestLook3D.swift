import SceneKit
import UIKit

/// Soft HT SoftCoachHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoachHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYYBlooms(on: root)
        addBYYStems(on: root)
        addBYYLeaves(on: root)
        addBYYBees(on: root)
        addBYYDew(on: root)
        addBYYGrass(on: root)
        addBYYButterfly(on: root)
        addBYYStone(on: root)
        addBYYSoil(on: root)
        addBYYCloth(on: root)
        addBYYBase(on: root)
        addBYYShadow(on: root)
        polishSoftCoachHarnessMossCrestMaterials(on: root)
    }

    private static func addBYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoachHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYYStems(on root: SCNNode) {
        if root.childNode(withName: "htBYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoachHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoachHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYYBees(on root: SCNNode) {
        if root.childNode(withName: "htBYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoachHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYYDew(on root: SCNNode) {
        if root.childNode(withName: "htBYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoachHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoachHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoachHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYYStone(on root: SCNNode) {
        if root.childNode(withName: "htBYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoachHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoachHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoachHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYYBase(on root: SCNNode) {
        if root.childNode(withName: "htBYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoachHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoachHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoachHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
