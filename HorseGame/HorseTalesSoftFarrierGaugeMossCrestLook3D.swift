import SceneKit
import UIKit

/// Soft HT SoftFarrierGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNKBlooms(on: root)
        addHNKStems(on: root)
        addHNKLeaves(on: root)
        addHNKBees(on: root)
        addHNKDew(on: root)
        addHNKGrass(on: root)
        addHNKButterfly(on: root)
        addHNKStone(on: root)
        addHNKSoil(on: root)
        addHNKCloth(on: root)
        addHNKBase(on: root)
        addHNKShadow(on: root)
        polishSoftFarrierGaugeMossCrestMaterials(on: root)
    }

    private static func addHNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNKStems(on root: SCNNode) {
        if root.childNode(withName: "htHNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNKBees(on root: SCNNode) {
        if root.childNode(withName: "htHNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNKDew(on root: SCNNode) {
        if root.childNode(withName: "htHNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNKStone(on root: SCNNode) {
        if root.childNode(withName: "htHNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNKBase(on root: SCNNode) {
        if root.childNode(withName: "htHNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
