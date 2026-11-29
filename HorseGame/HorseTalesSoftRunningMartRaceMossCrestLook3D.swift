import SceneKit
import UIKit

/// Soft HT SoftRunningMartRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunningMartRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMKBlooms(on: root)
        addGMKStems(on: root)
        addGMKLeaves(on: root)
        addGMKBees(on: root)
        addGMKDew(on: root)
        addGMKGrass(on: root)
        addGMKButterfly(on: root)
        addGMKStone(on: root)
        addGMKSoil(on: root)
        addGMKCloth(on: root)
        addGMKBase(on: root)
        addGMKShadow(on: root)
        polishSoftRunningMartRaceMossCrestMaterials(on: root)
    }

    private static func addGMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunningMartRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMKStems(on root: SCNNode) {
        if root.childNode(withName: "htGMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunningMartRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunningMartRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMKBees(on root: SCNNode) {
        if root.childNode(withName: "htGMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunningMartRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMKDew(on root: SCNNode) {
        if root.childNode(withName: "htGMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunningMartRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunningMartRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunningMartRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMKStone(on root: SCNNode) {
        if root.childNode(withName: "htGMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunningMartRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRunningMartRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRunningMartRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMKBase(on root: SCNNode) {
        if root.childNode(withName: "htGMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRunningMartRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRunningMartRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunningMartRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
