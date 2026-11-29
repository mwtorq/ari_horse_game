import SceneKit
import UIKit

/// Soft HT SoftAnchoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnchoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAndBlooms(on: root)
        addAndStems(on: root)
        addAndLeaves(on: root)
        addAndBees(on: root)
        addAndDew(on: root)
        addAndGrass(on: root)
        addAndButterfly(on: root)
        addAndStone(on: root)
        addAndSoil(on: root)
        addAndCloth(on: root)
        addAndBase(on: root)
        addAndShadow(on: root)
        polishSoftAnchoCrestMaterials(on: root)
    }

    private static func addAndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnchoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAndStems(on root: SCNNode) {
        if root.childNode(withName: "htAndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnchoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnchoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAndBees(on root: SCNNode) {
        if root.childNode(withName: "htAndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnchoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAndDew(on root: SCNNode) {
        if root.childNode(withName: "htAndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnchoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAndGrass(on root: SCNNode) {
        if root.childNode(withName: "htAndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnchoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnchoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAndStone(on root: SCNNode) {
        if root.childNode(withName: "htAndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnchoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAndSoil(on root: SCNNode) {
        if root.childNode(withName: "htAndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnchoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAndCloth(on root: SCNNode) {
        if root.childNode(withName: "htAndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnchoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAndBase(on root: SCNNode) {
        if root.childNode(withName: "htAndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnchoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAndShadow(on root: SCNNode) {
        if root.childNode(withName: "htAndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAndShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnchoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnchoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
