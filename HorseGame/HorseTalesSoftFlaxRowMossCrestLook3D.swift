import SceneKit
import UIKit

/// Soft HT SoftFlaxRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaxRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFKBlooms(on: root)
        addAFKStems(on: root)
        addAFKLeaves(on: root)
        addAFKBees(on: root)
        addAFKDew(on: root)
        addAFKGrass(on: root)
        addAFKButterfly(on: root)
        addAFKStone(on: root)
        addAFKSoil(on: root)
        addAFKCloth(on: root)
        addAFKBase(on: root)
        addAFKShadow(on: root)
        polishSoftFlaxRowMossCrestMaterials(on: root)
    }

    private static func addAFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaxRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFKStems(on root: SCNNode) {
        if root.childNode(withName: "htAFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaxRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaxRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFKBees(on root: SCNNode) {
        if root.childNode(withName: "htAFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaxRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFKDew(on root: SCNNode) {
        if root.childNode(withName: "htAFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaxRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaxRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaxRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFKStone(on root: SCNNode) {
        if root.childNode(withName: "htAFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaxRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlaxRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlaxRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFKBase(on root: SCNNode) {
        if root.childNode(withName: "htAFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlaxRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlaxRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaxRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
