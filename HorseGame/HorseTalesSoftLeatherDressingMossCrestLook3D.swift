import SceneKit
import UIKit

/// Soft HT SoftLeatherDressingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherDressingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFKBlooms(on: root)
        addBFKStems(on: root)
        addBFKLeaves(on: root)
        addBFKBees(on: root)
        addBFKDew(on: root)
        addBFKGrass(on: root)
        addBFKButterfly(on: root)
        addBFKStone(on: root)
        addBFKSoil(on: root)
        addBFKCloth(on: root)
        addBFKBase(on: root)
        addBFKShadow(on: root)
        polishSoftLeatherDressingMossCrestMaterials(on: root)
    }

    private static func addBFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherDressingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFKStems(on root: SCNNode) {
        if root.childNode(withName: "htBFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherDressingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherDressingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFKBees(on root: SCNNode) {
        if root.childNode(withName: "htBFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherDressingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFKDew(on root: SCNNode) {
        if root.childNode(withName: "htBFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherDressingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherDressingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherDressingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFKStone(on root: SCNNode) {
        if root.childNode(withName: "htBFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherDressingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeatherDressingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeatherDressingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFKBase(on root: SCNNode) {
        if root.childNode(withName: "htBFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeatherDressingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLeatherDressingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherDressingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
