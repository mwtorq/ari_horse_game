import SceneKit
import UIKit

/// Soft HT SoftTreeSwallowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeSwallowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHKBlooms(on: root)
        addBHKStems(on: root)
        addBHKLeaves(on: root)
        addBHKBees(on: root)
        addBHKDew(on: root)
        addBHKGrass(on: root)
        addBHKButterfly(on: root)
        addBHKStone(on: root)
        addBHKSoil(on: root)
        addBHKCloth(on: root)
        addBHKBase(on: root)
        addBHKShadow(on: root)
        polishSoftTreeSwallowMossCrestMaterials(on: root)
    }

    private static func addBHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeSwallowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHKStems(on root: SCNNode) {
        if root.childNode(withName: "htBHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeSwallowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeSwallowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHKBees(on root: SCNNode) {
        if root.childNode(withName: "htBHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeSwallowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHKDew(on root: SCNNode) {
        if root.childNode(withName: "htBHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeSwallowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeSwallowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeSwallowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHKStone(on root: SCNNode) {
        if root.childNode(withName: "htBHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeSwallowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHKBase(on root: SCNNode) {
        if root.childNode(withName: "htBHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreeSwallowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeSwallowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
