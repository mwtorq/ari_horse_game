import SceneKit
import UIKit

/// Soft HT SoftMatchstickCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMatchstickCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMaxBlooms(on: root)
        addMaxStems(on: root)
        addMaxLeaves(on: root)
        addMaxBees(on: root)
        addMaxDew(on: root)
        addMaxGrass(on: root)
        addMaxButterfly(on: root)
        addMaxStone(on: root)
        addMaxSoil(on: root)
        addMaxCloth(on: root)
        addMaxBase(on: root)
        addMaxShadow(on: root)
        polishSoftMatchstickCrestMaterials(on: root)
    }

    private static func addMaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMatchstickCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaxStems(on root: SCNNode) {
        if root.childNode(withName: "htMaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMatchstickCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMatchstickCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMaxBees(on root: SCNNode) {
        if root.childNode(withName: "htMaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMatchstickCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaxDew(on root: SCNNode) {
        if root.childNode(withName: "htMaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMatchstickCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMatchstickCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMatchstickCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaxStone(on root: SCNNode) {
        if root.childNode(withName: "htMaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMatchstickCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatchstickCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatchstickCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaxBase(on root: SCNNode) {
        if root.childNode(withName: "htMaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatchstickCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatchstickCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMatchstickCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
