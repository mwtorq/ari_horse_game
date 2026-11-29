import SceneKit
import UIKit

/// Soft HT SoftWesternSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWesternSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXKBlooms(on: root)
        addAXKStems(on: root)
        addAXKLeaves(on: root)
        addAXKBees(on: root)
        addAXKDew(on: root)
        addAXKGrass(on: root)
        addAXKButterfly(on: root)
        addAXKStone(on: root)
        addAXKSoil(on: root)
        addAXKCloth(on: root)
        addAXKBase(on: root)
        addAXKShadow(on: root)
        polishSoftWesternSaddleMossCrestMaterials(on: root)
    }

    private static func addAXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWesternSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXKStems(on root: SCNNode) {
        if root.childNode(withName: "htAXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWesternSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWesternSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXKBees(on root: SCNNode) {
        if root.childNode(withName: "htAXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWesternSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXKDew(on root: SCNNode) {
        if root.childNode(withName: "htAXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWesternSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWesternSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWesternSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXKStone(on root: SCNNode) {
        if root.childNode(withName: "htAXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWesternSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXKBase(on root: SCNNode) {
        if root.childNode(withName: "htAXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWesternSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
