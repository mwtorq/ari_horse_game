import SceneKit
import UIKit

/// Soft HT SoftScrollInkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollInkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJKBlooms(on: root)
        addJJKStems(on: root)
        addJJKLeaves(on: root)
        addJJKBees(on: root)
        addJJKDew(on: root)
        addJJKGrass(on: root)
        addJJKButterfly(on: root)
        addJJKStone(on: root)
        addJJKSoil(on: root)
        addJJKCloth(on: root)
        addJJKBase(on: root)
        addJJKShadow(on: root)
        polishSoftScrollInkBarnMossCrestMaterials(on: root)
    }

    private static func addJJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollInkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJKStems(on root: SCNNode) {
        if root.childNode(withName: "htJJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollInkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollInkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJKBees(on root: SCNNode) {
        if root.childNode(withName: "htJJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollInkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJKDew(on root: SCNNode) {
        if root.childNode(withName: "htJJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollInkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollInkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollInkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJKStone(on root: SCNNode) {
        if root.childNode(withName: "htJJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollInkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollInkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollInkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJKBase(on root: SCNNode) {
        if root.childNode(withName: "htJJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollInkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollInkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollInkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
