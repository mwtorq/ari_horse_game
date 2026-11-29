import SceneKit
import UIKit

/// Soft HT SoftLidClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAKBlooms(on: root)
        addKAKStems(on: root)
        addKAKLeaves(on: root)
        addKAKBees(on: root)
        addKAKDew(on: root)
        addKAKGrass(on: root)
        addKAKButterfly(on: root)
        addKAKStone(on: root)
        addKAKSoil(on: root)
        addKAKCloth(on: root)
        addKAKBase(on: root)
        addKAKShadow(on: root)
        polishSoftLidClockBarnMossCrestMaterials(on: root)
    }

    private static func addKAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAKStems(on root: SCNNode) {
        if root.childNode(withName: "htKAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAKBees(on root: SCNNode) {
        if root.childNode(withName: "htKAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAKDew(on root: SCNNode) {
        if root.childNode(withName: "htKAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAKStone(on root: SCNNode) {
        if root.childNode(withName: "htKAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAKBase(on root: SCNNode) {
        if root.childNode(withName: "htKAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLidClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
