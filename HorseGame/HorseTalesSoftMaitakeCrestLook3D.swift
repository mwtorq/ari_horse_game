import SceneKit
import UIKit

/// Soft HT SoftMaitakeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaitakeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMajBlooms(on: root)
        addMajStems(on: root)
        addMajLeaves(on: root)
        addMajBees(on: root)
        addMajDew(on: root)
        addMajGrass(on: root)
        addMajButterfly(on: root)
        addMajStone(on: root)
        addMajSoil(on: root)
        addMajCloth(on: root)
        addMajBase(on: root)
        addMajShadow(on: root)
        polishSoftMaitakeCrestMaterials(on: root)
    }

    private static func addMajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaitakeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMajStems(on root: SCNNode) {
        if root.childNode(withName: "htMajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaitakeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaitakeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMajBees(on root: SCNNode) {
        if root.childNode(withName: "htMajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaitakeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMajDew(on root: SCNNode) {
        if root.childNode(withName: "htMajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaitakeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMajGrass(on root: SCNNode) {
        if root.childNode(withName: "htMajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaitakeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaitakeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMajStone(on root: SCNNode) {
        if root.childNode(withName: "htMajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaitakeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMajSoil(on root: SCNNode) {
        if root.childNode(withName: "htMajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaitakeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMajCloth(on root: SCNNode) {
        if root.childNode(withName: "htMajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaitakeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMajBase(on root: SCNNode) {
        if root.childNode(withName: "htMajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaitakeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMajShadow(on root: SCNNode) {
        if root.childNode(withName: "htMajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMajShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMaitakeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaitakeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
