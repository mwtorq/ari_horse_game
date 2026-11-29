import SceneKit
import UIKit

/// Soft HT SoftSidelineHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSidelineHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNKBlooms(on: root)
        addCNKStems(on: root)
        addCNKLeaves(on: root)
        addCNKBees(on: root)
        addCNKDew(on: root)
        addCNKGrass(on: root)
        addCNKButterfly(on: root)
        addCNKStone(on: root)
        addCNKSoil(on: root)
        addCNKCloth(on: root)
        addCNKBase(on: root)
        addCNKShadow(on: root)
        polishSoftSidelineHobbleMossCrestMaterials(on: root)
    }

    private static func addCNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSidelineHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNKStems(on root: SCNNode) {
        if root.childNode(withName: "htCNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSidelineHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSidelineHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNKBees(on root: SCNNode) {
        if root.childNode(withName: "htCNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSidelineHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNKDew(on root: SCNNode) {
        if root.childNode(withName: "htCNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSidelineHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSidelineHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSidelineHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNKStone(on root: SCNNode) {
        if root.childNode(withName: "htCNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSidelineHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSidelineHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSidelineHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNKBase(on root: SCNNode) {
        if root.childNode(withName: "htCNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSidelineHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSidelineHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSidelineHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
