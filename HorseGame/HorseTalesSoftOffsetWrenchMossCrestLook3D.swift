import SceneKit
import UIKit

/// Soft HT SoftOffsetWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOffsetWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWKBlooms(on: root)
        addCWKStems(on: root)
        addCWKLeaves(on: root)
        addCWKBees(on: root)
        addCWKDew(on: root)
        addCWKGrass(on: root)
        addCWKButterfly(on: root)
        addCWKStone(on: root)
        addCWKSoil(on: root)
        addCWKCloth(on: root)
        addCWKBase(on: root)
        addCWKShadow(on: root)
        polishSoftOffsetWrenchMossCrestMaterials(on: root)
    }

    private static func addCWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOffsetWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWKStems(on root: SCNNode) {
        if root.childNode(withName: "htCWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOffsetWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOffsetWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWKBees(on root: SCNNode) {
        if root.childNode(withName: "htCWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOffsetWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWKDew(on root: SCNNode) {
        if root.childNode(withName: "htCWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOffsetWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOffsetWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOffsetWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWKStone(on root: SCNNode) {
        if root.childNode(withName: "htCWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOffsetWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOffsetWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOffsetWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWKBase(on root: SCNNode) {
        if root.childNode(withName: "htCWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOffsetWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOffsetWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOffsetWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
