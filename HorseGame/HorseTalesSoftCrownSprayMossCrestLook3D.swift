import SceneKit
import UIKit

/// Soft HT SoftCrownSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGKBlooms(on: root)
        addJGKStems(on: root)
        addJGKLeaves(on: root)
        addJGKBees(on: root)
        addJGKDew(on: root)
        addJGKGrass(on: root)
        addJGKButterfly(on: root)
        addJGKStone(on: root)
        addJGKSoil(on: root)
        addJGKCloth(on: root)
        addJGKBase(on: root)
        addJGKShadow(on: root)
        polishSoftCrownSprayMossCrestMaterials(on: root)
    }

    private static func addJGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGKStems(on root: SCNNode) {
        if root.childNode(withName: "htJGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGKBees(on root: SCNNode) {
        if root.childNode(withName: "htJGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGKDew(on root: SCNNode) {
        if root.childNode(withName: "htJGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGKStone(on root: SCNNode) {
        if root.childNode(withName: "htJGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGKBase(on root: SCNNode) {
        if root.childNode(withName: "htJGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrownSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
