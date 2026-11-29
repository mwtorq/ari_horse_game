import SceneKit
import UIKit

/// Soft HT SoftCoatPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoatPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGajBlooms(on: root)
        addGajStems(on: root)
        addGajLeaves(on: root)
        addGajBees(on: root)
        addGajDew(on: root)
        addGajGrass(on: root)
        addGajButterfly(on: root)
        addGajStone(on: root)
        addGajSoil(on: root)
        addGajCloth(on: root)
        addGajBase(on: root)
        addGajShadow(on: root)
        polishSoftCoatPegMossCrestMaterials(on: root)
    }

    private static func addGajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoatPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGajStems(on root: SCNNode) {
        if root.childNode(withName: "htGajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoatPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoatPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGajBees(on root: SCNNode) {
        if root.childNode(withName: "htGajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoatPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGajDew(on root: SCNNode) {
        if root.childNode(withName: "htGajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoatPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGajGrass(on root: SCNNode) {
        if root.childNode(withName: "htGajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoatPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoatPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGajStone(on root: SCNNode) {
        if root.childNode(withName: "htGajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoatPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGajSoil(on root: SCNNode) {
        if root.childNode(withName: "htGajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoatPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGajCloth(on root: SCNNode) {
        if root.childNode(withName: "htGajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoatPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGajBase(on root: SCNNode) {
        if root.childNode(withName: "htGajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoatPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGajShadow(on root: SCNNode) {
        if root.childNode(withName: "htGajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGajShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoatPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoatPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
