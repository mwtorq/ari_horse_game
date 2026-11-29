import SceneKit
import UIKit

/// Soft HT SoftPopcorn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPopcornLook3D {

    static func applyAll(on root: SCNNode) {
        addPcnBlooms(on: root)
        addPcnStems(on: root)
        addPcnLeaves(on: root)
        addPcnBees(on: root)
        addPcnDew(on: root)
        addPcnGrass(on: root)
        addPcnButterfly(on: root)
        addPcnStone(on: root)
        addPcnSoil(on: root)
        addPcnCloth(on: root)
        addPcnBase(on: root)
        addPcnShadow(on: root)
        polishSoftPopcornMaterials(on: root)
    }

    private static func addPcnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPcnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPopcornBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcnStems(on root: SCNNode) {
        if root.childNode(withName: "htPcnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPopcornStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPcnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPopcornLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPcnBees(on root: SCNNode) {
        if root.childNode(withName: "htPcnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPopcornBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcnDew(on root: SCNNode) {
        if root.childNode(withName: "htPcnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPopcornDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPcnGrass(on root: SCNNode) {
        if root.childNode(withName: "htPcnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPopcornGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPcnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPcnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPopcornButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcnStone(on root: SCNNode) {
        if root.childNode(withName: "htPcnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPopcornStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcnSoil(on root: SCNNode) {
        if root.childNode(withName: "htPcnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPopcornSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcnCloth(on root: SCNNode) {
        if root.childNode(withName: "htPcnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPopcornCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcnBase(on root: SCNNode) {
        if root.childNode(withName: "htPcnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPopcornBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcnShadow(on root: SCNNode) {
        if root.childNode(withName: "htPcnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPopcornShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPopcornMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
