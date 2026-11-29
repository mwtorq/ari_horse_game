import SceneKit
import UIKit

/// Soft HT SoftPadStackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadStackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYKBlooms(on: root)
        addAYKStems(on: root)
        addAYKLeaves(on: root)
        addAYKBees(on: root)
        addAYKDew(on: root)
        addAYKGrass(on: root)
        addAYKButterfly(on: root)
        addAYKStone(on: root)
        addAYKSoil(on: root)
        addAYKCloth(on: root)
        addAYKBase(on: root)
        addAYKShadow(on: root)
        polishSoftPadStackMossCrestMaterials(on: root)
    }

    private static func addAYKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadStackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYKStems(on root: SCNNode) {
        if root.childNode(withName: "htAYKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadStackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadStackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYKBees(on root: SCNNode) {
        if root.childNode(withName: "htAYKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadStackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYKDew(on root: SCNNode) {
        if root.childNode(withName: "htAYKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadStackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadStackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadStackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYKStone(on root: SCNNode) {
        if root.childNode(withName: "htAYKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadStackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPadStackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPadStackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYKBase(on root: SCNNode) {
        if root.childNode(withName: "htAYKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPadStackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPadStackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadStackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
