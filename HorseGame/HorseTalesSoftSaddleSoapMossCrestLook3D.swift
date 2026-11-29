import SceneKit
import UIKit

/// Soft HT SoftSaddleSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBKBlooms(on: root)
        addBBKStems(on: root)
        addBBKLeaves(on: root)
        addBBKBees(on: root)
        addBBKDew(on: root)
        addBBKGrass(on: root)
        addBBKButterfly(on: root)
        addBBKStone(on: root)
        addBBKSoil(on: root)
        addBBKCloth(on: root)
        addBBKBase(on: root)
        addBBKShadow(on: root)
        polishSoftSaddleSoapMossCrestMaterials(on: root)
    }

    private static func addBBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBKStems(on root: SCNNode) {
        if root.childNode(withName: "htBBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBKBees(on root: SCNNode) {
        if root.childNode(withName: "htBBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBKDew(on root: SCNNode) {
        if root.childNode(withName: "htBBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBKStone(on root: SCNNode) {
        if root.childNode(withName: "htBBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBKBase(on root: SCNNode) {
        if root.childNode(withName: "htBBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddleSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
