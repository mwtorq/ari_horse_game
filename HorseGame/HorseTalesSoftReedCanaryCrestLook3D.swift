import SceneKit
import UIKit

/// Soft HT SoftReedCanaryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReedCanaryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRcnBlooms(on: root)
        addRcnStems(on: root)
        addRcnLeaves(on: root)
        addRcnBees(on: root)
        addRcnDew(on: root)
        addRcnGrass(on: root)
        addRcnButterfly(on: root)
        addRcnStone(on: root)
        addRcnSoil(on: root)
        addRcnCloth(on: root)
        addRcnBase(on: root)
        addRcnShadow(on: root)
        polishSoftReedCanaryCrestMaterials(on: root)
    }

    private static func addRcnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRcnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReedCanaryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRcnStems(on root: SCNNode) {
        if root.childNode(withName: "htRcnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReedCanaryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRcnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRcnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReedCanaryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRcnBees(on root: SCNNode) {
        if root.childNode(withName: "htRcnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReedCanaryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRcnDew(on root: SCNNode) {
        if root.childNode(withName: "htRcnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReedCanaryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRcnGrass(on root: SCNNode) {
        if root.childNode(withName: "htRcnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReedCanaryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRcnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRcnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReedCanaryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRcnStone(on root: SCNNode) {
        if root.childNode(withName: "htRcnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReedCanaryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRcnSoil(on root: SCNNode) {
        if root.childNode(withName: "htRcnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReedCanaryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRcnCloth(on root: SCNNode) {
        if root.childNode(withName: "htRcnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReedCanaryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRcnBase(on root: SCNNode) {
        if root.childNode(withName: "htRcnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReedCanaryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRcnShadow(on root: SCNNode) {
        if root.childNode(withName: "htRcnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRcnShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReedCanaryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReedCanaryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
