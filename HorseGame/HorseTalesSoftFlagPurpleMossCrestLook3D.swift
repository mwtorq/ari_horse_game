import SceneKit
import UIKit

/// Soft HT SoftFlagPurpleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagPurpleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWKBlooms(on: root)
        addIWKStems(on: root)
        addIWKLeaves(on: root)
        addIWKBees(on: root)
        addIWKDew(on: root)
        addIWKGrass(on: root)
        addIWKButterfly(on: root)
        addIWKStone(on: root)
        addIWKSoil(on: root)
        addIWKCloth(on: root)
        addIWKBase(on: root)
        addIWKShadow(on: root)
        polishSoftFlagPurpleMossCrestMaterials(on: root)
    }

    private static func addIWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagPurpleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWKStems(on root: SCNNode) {
        if root.childNode(withName: "htIWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagPurpleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagPurpleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWKBees(on root: SCNNode) {
        if root.childNode(withName: "htIWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagPurpleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWKDew(on root: SCNNode) {
        if root.childNode(withName: "htIWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagPurpleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagPurpleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagPurpleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWKStone(on root: SCNNode) {
        if root.childNode(withName: "htIWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagPurpleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPurpleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPurpleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWKBase(on root: SCNNode) {
        if root.childNode(withName: "htIWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPurpleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPurpleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagPurpleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
