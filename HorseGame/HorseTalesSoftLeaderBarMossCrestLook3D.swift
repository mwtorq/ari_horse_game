import SceneKit
import UIKit

/// Soft HT SoftLeaderBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeaderBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXKBlooms(on: root)
        addBXKStems(on: root)
        addBXKLeaves(on: root)
        addBXKBees(on: root)
        addBXKDew(on: root)
        addBXKGrass(on: root)
        addBXKButterfly(on: root)
        addBXKStone(on: root)
        addBXKSoil(on: root)
        addBXKCloth(on: root)
        addBXKBase(on: root)
        addBXKShadow(on: root)
        polishSoftLeaderBarMossCrestMaterials(on: root)
    }

    private static func addBXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeaderBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXKStems(on root: SCNNode) {
        if root.childNode(withName: "htBXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeaderBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeaderBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXKBees(on root: SCNNode) {
        if root.childNode(withName: "htBXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeaderBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXKDew(on root: SCNNode) {
        if root.childNode(withName: "htBXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeaderBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeaderBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeaderBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXKStone(on root: SCNNode) {
        if root.childNode(withName: "htBXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeaderBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeaderBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeaderBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXKBase(on root: SCNNode) {
        if root.childNode(withName: "htBXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeaderBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeaderBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeaderBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
