import SceneKit
import UIKit

/// Soft HT SoftFanNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFanNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNKBlooms(on: root)
        addDNKStems(on: root)
        addDNKLeaves(on: root)
        addDNKBees(on: root)
        addDNKDew(on: root)
        addDNKGrass(on: root)
        addDNKButterfly(on: root)
        addDNKStone(on: root)
        addDNKSoil(on: root)
        addDNKCloth(on: root)
        addDNKBase(on: root)
        addDNKShadow(on: root)
        polishSoftFanNozzleMossCrestMaterials(on: root)
    }

    private static func addDNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFanNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNKStems(on root: SCNNode) {
        if root.childNode(withName: "htDNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFanNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFanNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNKBees(on root: SCNNode) {
        if root.childNode(withName: "htDNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFanNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNKDew(on root: SCNNode) {
        if root.childNode(withName: "htDNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFanNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFanNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFanNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNKStone(on root: SCNNode) {
        if root.childNode(withName: "htDNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFanNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNKBase(on root: SCNNode) {
        if root.childNode(withName: "htDNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFanNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFanNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
