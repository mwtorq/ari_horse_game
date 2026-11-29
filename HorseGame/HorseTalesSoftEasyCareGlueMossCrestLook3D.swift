import SceneKit
import UIKit

/// Soft HT SoftEasyCareGlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasyCareGlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHKBlooms(on: root)
        addCHKStems(on: root)
        addCHKLeaves(on: root)
        addCHKBees(on: root)
        addCHKDew(on: root)
        addCHKGrass(on: root)
        addCHKButterfly(on: root)
        addCHKStone(on: root)
        addCHKSoil(on: root)
        addCHKCloth(on: root)
        addCHKBase(on: root)
        addCHKShadow(on: root)
        polishSoftEasyCareGlueMossCrestMaterials(on: root)
    }

    private static func addCHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasyCareGlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHKStems(on root: SCNNode) {
        if root.childNode(withName: "htCHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasyCareGlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasyCareGlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHKBees(on root: SCNNode) {
        if root.childNode(withName: "htCHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasyCareGlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHKDew(on root: SCNNode) {
        if root.childNode(withName: "htCHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasyCareGlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasyCareGlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasyCareGlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHKStone(on root: SCNNode) {
        if root.childNode(withName: "htCHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasyCareGlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyCareGlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyCareGlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHKBase(on root: SCNNode) {
        if root.childNode(withName: "htCHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyCareGlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyCareGlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasyCareGlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
