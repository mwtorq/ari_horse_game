import SceneKit
import UIKit

/// Soft HT SoftCrossFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSKBlooms(on: root)
        addCSKStems(on: root)
        addCSKLeaves(on: root)
        addCSKBees(on: root)
        addCSKDew(on: root)
        addCSKGrass(on: root)
        addCSKButterfly(on: root)
        addCSKStone(on: root)
        addCSKSoil(on: root)
        addCSKCloth(on: root)
        addCSKBase(on: root)
        addCSKShadow(on: root)
        polishSoftCrossFittingMossCrestMaterials(on: root)
    }

    private static func addCSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSKStems(on root: SCNNode) {
        if root.childNode(withName: "htCSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSKBees(on root: SCNNode) {
        if root.childNode(withName: "htCSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSKDew(on root: SCNNode) {
        if root.childNode(withName: "htCSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSKStone(on root: SCNNode) {
        if root.childNode(withName: "htCSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSKBase(on root: SCNNode) {
        if root.childNode(withName: "htCSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
