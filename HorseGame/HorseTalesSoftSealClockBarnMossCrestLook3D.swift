import SceneKit
import UIKit

/// Soft HT SoftSealClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKKBlooms(on: root)
        addJKKStems(on: root)
        addJKKLeaves(on: root)
        addJKKBees(on: root)
        addJKKDew(on: root)
        addJKKGrass(on: root)
        addJKKButterfly(on: root)
        addJKKStone(on: root)
        addJKKSoil(on: root)
        addJKKCloth(on: root)
        addJKKBase(on: root)
        addJKKShadow(on: root)
        polishSoftSealClockBarnMossCrestMaterials(on: root)
    }

    private static func addJKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKKStems(on root: SCNNode) {
        if root.childNode(withName: "htJKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKKBees(on root: SCNNode) {
        if root.childNode(withName: "htJKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKKDew(on root: SCNNode) {
        if root.childNode(withName: "htJKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKKStone(on root: SCNNode) {
        if root.childNode(withName: "htJKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKKBase(on root: SCNNode) {
        if root.childNode(withName: "htJKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSealClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
