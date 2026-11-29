import SceneKit
import UIKit

/// Soft HT SoftWaterIrisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterIrisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOajBlooms(on: root)
        addOajStems(on: root)
        addOajLeaves(on: root)
        addOajBees(on: root)
        addOajDew(on: root)
        addOajGrass(on: root)
        addOajButterfly(on: root)
        addOajStone(on: root)
        addOajSoil(on: root)
        addOajCloth(on: root)
        addOajBase(on: root)
        addOajShadow(on: root)
        polishSoftWaterIrisMossCrestMaterials(on: root)
    }

    private static func addOajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterIrisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOajStems(on root: SCNNode) {
        if root.childNode(withName: "htOajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterIrisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterIrisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOajBees(on root: SCNNode) {
        if root.childNode(withName: "htOajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterIrisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOajDew(on root: SCNNode) {
        if root.childNode(withName: "htOajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterIrisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOajGrass(on root: SCNNode) {
        if root.childNode(withName: "htOajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterIrisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterIrisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOajStone(on root: SCNNode) {
        if root.childNode(withName: "htOajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterIrisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOajSoil(on root: SCNNode) {
        if root.childNode(withName: "htOajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterIrisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOajCloth(on root: SCNNode) {
        if root.childNode(withName: "htOajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterIrisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOajBase(on root: SCNNode) {
        if root.childNode(withName: "htOajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterIrisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOajShadow(on root: SCNNode) {
        if root.childNode(withName: "htOajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOajShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterIrisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterIrisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
