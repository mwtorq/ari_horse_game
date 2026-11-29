import SceneKit
import UIKit

/// Soft HT SoftCrestPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVKBlooms(on: root)
        addJVKStems(on: root)
        addJVKLeaves(on: root)
        addJVKBees(on: root)
        addJVKDew(on: root)
        addJVKGrass(on: root)
        addJVKButterfly(on: root)
        addJVKStone(on: root)
        addJVKSoil(on: root)
        addJVKCloth(on: root)
        addJVKBase(on: root)
        addJVKShadow(on: root)
        polishSoftCrestPegBarnMossCrestMaterials(on: root)
    }

    private static func addJVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVKStems(on root: SCNNode) {
        if root.childNode(withName: "htJVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVKBees(on root: SCNNode) {
        if root.childNode(withName: "htJVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVKDew(on root: SCNNode) {
        if root.childNode(withName: "htJVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVKStone(on root: SCNNode) {
        if root.childNode(withName: "htJVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVKBase(on root: SCNNode) {
        if root.childNode(withName: "htJVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrestPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
