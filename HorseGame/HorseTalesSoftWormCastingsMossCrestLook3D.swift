import SceneKit
import UIKit

/// Soft HT SoftWormCastingsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWormCastingsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQKBlooms(on: root)
        addDQKStems(on: root)
        addDQKLeaves(on: root)
        addDQKBees(on: root)
        addDQKDew(on: root)
        addDQKGrass(on: root)
        addDQKButterfly(on: root)
        addDQKStone(on: root)
        addDQKSoil(on: root)
        addDQKCloth(on: root)
        addDQKBase(on: root)
        addDQKShadow(on: root)
        polishSoftWormCastingsMossCrestMaterials(on: root)
    }

    private static func addDQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWormCastingsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQKStems(on root: SCNNode) {
        if root.childNode(withName: "htDQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWormCastingsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWormCastingsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQKBees(on root: SCNNode) {
        if root.childNode(withName: "htDQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWormCastingsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQKDew(on root: SCNNode) {
        if root.childNode(withName: "htDQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWormCastingsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWormCastingsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWormCastingsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQKStone(on root: SCNNode) {
        if root.childNode(withName: "htDQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWormCastingsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormCastingsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormCastingsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQKBase(on root: SCNNode) {
        if root.childNode(withName: "htDQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormCastingsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormCastingsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWormCastingsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
