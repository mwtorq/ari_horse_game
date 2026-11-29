import SceneKit
import UIKit

/// Soft HT SoftNailBoxForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailBoxForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZKBlooms(on: root)
        addEZKStems(on: root)
        addEZKLeaves(on: root)
        addEZKBees(on: root)
        addEZKDew(on: root)
        addEZKGrass(on: root)
        addEZKButterfly(on: root)
        addEZKStone(on: root)
        addEZKSoil(on: root)
        addEZKCloth(on: root)
        addEZKBase(on: root)
        addEZKShadow(on: root)
        polishSoftNailBoxForgeMossCrestMaterials(on: root)
    }

    private static func addEZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailBoxForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZKStems(on root: SCNNode) {
        if root.childNode(withName: "htEZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailBoxForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailBoxForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZKBees(on root: SCNNode) {
        if root.childNode(withName: "htEZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailBoxForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZKDew(on root: SCNNode) {
        if root.childNode(withName: "htEZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailBoxForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailBoxForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailBoxForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZKStone(on root: SCNNode) {
        if root.childNode(withName: "htEZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailBoxForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailBoxForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailBoxForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZKBase(on root: SCNNode) {
        if root.childNode(withName: "htEZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailBoxForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailBoxForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailBoxForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
