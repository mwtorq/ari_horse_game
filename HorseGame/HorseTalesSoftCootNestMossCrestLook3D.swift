import SceneKit
import UIKit

/// Soft HT SoftCootNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCootNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLKBlooms(on: root)
        addBLKStems(on: root)
        addBLKLeaves(on: root)
        addBLKBees(on: root)
        addBLKDew(on: root)
        addBLKGrass(on: root)
        addBLKButterfly(on: root)
        addBLKStone(on: root)
        addBLKSoil(on: root)
        addBLKCloth(on: root)
        addBLKBase(on: root)
        addBLKShadow(on: root)
        polishSoftCootNestMossCrestMaterials(on: root)
    }

    private static func addBLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCootNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLKStems(on root: SCNNode) {
        if root.childNode(withName: "htBLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCootNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCootNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLKBees(on root: SCNNode) {
        if root.childNode(withName: "htBLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCootNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLKDew(on root: SCNNode) {
        if root.childNode(withName: "htBLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCootNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCootNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCootNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLKStone(on root: SCNNode) {
        if root.childNode(withName: "htBLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCootNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCootNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCootNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLKBase(on root: SCNNode) {
        if root.childNode(withName: "htBLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCootNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCootNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCootNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
