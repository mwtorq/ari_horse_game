import SceneKit
import UIKit

/// Soft HT SoftCuttingGuideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuttingGuideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJKBlooms(on: root)
        addEJKStems(on: root)
        addEJKLeaves(on: root)
        addEJKBees(on: root)
        addEJKDew(on: root)
        addEJKGrass(on: root)
        addEJKButterfly(on: root)
        addEJKStone(on: root)
        addEJKSoil(on: root)
        addEJKCloth(on: root)
        addEJKBase(on: root)
        addEJKShadow(on: root)
        polishSoftCuttingGuideMossCrestMaterials(on: root)
    }

    private static func addEJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuttingGuideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJKStems(on root: SCNNode) {
        if root.childNode(withName: "htEJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuttingGuideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuttingGuideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJKBees(on root: SCNNode) {
        if root.childNode(withName: "htEJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuttingGuideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJKDew(on root: SCNNode) {
        if root.childNode(withName: "htEJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuttingGuideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuttingGuideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuttingGuideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJKStone(on root: SCNNode) {
        if root.childNode(withName: "htEJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuttingGuideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCuttingGuideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCuttingGuideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJKBase(on root: SCNNode) {
        if root.childNode(withName: "htEJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCuttingGuideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCuttingGuideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuttingGuideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
