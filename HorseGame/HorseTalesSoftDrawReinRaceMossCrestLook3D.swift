import SceneKit
import UIKit

/// Soft HT SoftDrawReinRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawReinRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKKBlooms(on: root)
        addGKKStems(on: root)
        addGKKLeaves(on: root)
        addGKKBees(on: root)
        addGKKDew(on: root)
        addGKKGrass(on: root)
        addGKKButterfly(on: root)
        addGKKStone(on: root)
        addGKKSoil(on: root)
        addGKKCloth(on: root)
        addGKKBase(on: root)
        addGKKShadow(on: root)
        polishSoftDrawReinRaceMossCrestMaterials(on: root)
    }

    private static func addGKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawReinRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKKStems(on root: SCNNode) {
        if root.childNode(withName: "htGKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawReinRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawReinRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKKBees(on root: SCNNode) {
        if root.childNode(withName: "htGKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawReinRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKKDew(on root: SCNNode) {
        if root.childNode(withName: "htGKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawReinRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawReinRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawReinRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKKStone(on root: SCNNode) {
        if root.childNode(withName: "htGKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawReinRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKKBase(on root: SCNNode) {
        if root.childNode(withName: "htGKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrawReinRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawReinRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
