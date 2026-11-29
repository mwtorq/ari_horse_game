import SceneKit
import UIKit

/// Soft HT SoftScarletRunnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarletRunnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACKBlooms(on: root)
        addACKStems(on: root)
        addACKLeaves(on: root)
        addACKBees(on: root)
        addACKDew(on: root)
        addACKGrass(on: root)
        addACKButterfly(on: root)
        addACKStone(on: root)
        addACKSoil(on: root)
        addACKCloth(on: root)
        addACKBase(on: root)
        addACKShadow(on: root)
        polishSoftScarletRunnerMossCrestMaterials(on: root)
    }

    private static func addACKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarletRunnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACKStems(on root: SCNNode) {
        if root.childNode(withName: "htACKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarletRunnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarletRunnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACKBees(on root: SCNNode) {
        if root.childNode(withName: "htACKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarletRunnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACKDew(on root: SCNNode) {
        if root.childNode(withName: "htACKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarletRunnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACKGrass(on root: SCNNode) {
        if root.childNode(withName: "htACKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarletRunnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarletRunnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACKStone(on root: SCNNode) {
        if root.childNode(withName: "htACKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarletRunnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACKSoil(on root: SCNNode) {
        if root.childNode(withName: "htACKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletRunnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACKCloth(on root: SCNNode) {
        if root.childNode(withName: "htACKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletRunnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACKBase(on root: SCNNode) {
        if root.childNode(withName: "htACKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletRunnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACKShadow(on root: SCNNode) {
        if root.childNode(withName: "htACKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScarletRunnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarletRunnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
