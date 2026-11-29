import SceneKit
import UIKit

/// Soft HT SoftQuiltChestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltChestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDajBlooms(on: root)
        addDajStems(on: root)
        addDajLeaves(on: root)
        addDajBees(on: root)
        addDajDew(on: root)
        addDajGrass(on: root)
        addDajButterfly(on: root)
        addDajStone(on: root)
        addDajSoil(on: root)
        addDajCloth(on: root)
        addDajBase(on: root)
        addDajShadow(on: root)
        polishSoftQuiltChestMossCrestMaterials(on: root)
    }

    private static func addDajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltChestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDajStems(on root: SCNNode) {
        if root.childNode(withName: "htDajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltChestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltChestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDajBees(on root: SCNNode) {
        if root.childNode(withName: "htDajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltChestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDajDew(on root: SCNNode) {
        if root.childNode(withName: "htDajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltChestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDajGrass(on root: SCNNode) {
        if root.childNode(withName: "htDajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltChestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltChestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDajStone(on root: SCNNode) {
        if root.childNode(withName: "htDajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltChestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDajSoil(on root: SCNNode) {
        if root.childNode(withName: "htDajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuiltChestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDajCloth(on root: SCNNode) {
        if root.childNode(withName: "htDajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuiltChestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDajBase(on root: SCNNode) {
        if root.childNode(withName: "htDajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuiltChestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDajShadow(on root: SCNNode) {
        if root.childNode(withName: "htDajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDajShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softQuiltChestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltChestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
