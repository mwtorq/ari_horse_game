import SceneKit
import UIKit

/// Soft HT SoftSkunkCabbageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkunkCabbageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQajBlooms(on: root)
        addQajStems(on: root)
        addQajLeaves(on: root)
        addQajBees(on: root)
        addQajDew(on: root)
        addQajGrass(on: root)
        addQajButterfly(on: root)
        addQajStone(on: root)
        addQajSoil(on: root)
        addQajCloth(on: root)
        addQajBase(on: root)
        addQajShadow(on: root)
        polishSoftSkunkCabbageMossCrestMaterials(on: root)
    }

    private static func addQajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkunkCabbageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQajStems(on root: SCNNode) {
        if root.childNode(withName: "htQajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkunkCabbageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkunkCabbageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQajBees(on root: SCNNode) {
        if root.childNode(withName: "htQajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkunkCabbageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQajDew(on root: SCNNode) {
        if root.childNode(withName: "htQajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkunkCabbageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQajGrass(on root: SCNNode) {
        if root.childNode(withName: "htQajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkunkCabbageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkunkCabbageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQajStone(on root: SCNNode) {
        if root.childNode(withName: "htQajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkunkCabbageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQajSoil(on root: SCNNode) {
        if root.childNode(withName: "htQajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSkunkCabbageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQajCloth(on root: SCNNode) {
        if root.childNode(withName: "htQajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSkunkCabbageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQajBase(on root: SCNNode) {
        if root.childNode(withName: "htQajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSkunkCabbageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQajShadow(on root: SCNNode) {
        if root.childNode(withName: "htQajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQajShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSkunkCabbageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkunkCabbageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
