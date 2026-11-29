import SceneKit
import UIKit

/// Soft HT SoftStudTapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudTapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFKBlooms(on: root)
        addCFKStems(on: root)
        addCFKLeaves(on: root)
        addCFKBees(on: root)
        addCFKDew(on: root)
        addCFKGrass(on: root)
        addCFKButterfly(on: root)
        addCFKStone(on: root)
        addCFKSoil(on: root)
        addCFKCloth(on: root)
        addCFKBase(on: root)
        addCFKShadow(on: root)
        polishSoftStudTapMossCrestMaterials(on: root)
    }

    private static func addCFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudTapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFKStems(on root: SCNNode) {
        if root.childNode(withName: "htCFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudTapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudTapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFKBees(on root: SCNNode) {
        if root.childNode(withName: "htCFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudTapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFKDew(on root: SCNNode) {
        if root.childNode(withName: "htCFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudTapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudTapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudTapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFKStone(on root: SCNNode) {
        if root.childNode(withName: "htCFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudTapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudTapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudTapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFKBase(on root: SCNNode) {
        if root.childNode(withName: "htCFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudTapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudTapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudTapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
