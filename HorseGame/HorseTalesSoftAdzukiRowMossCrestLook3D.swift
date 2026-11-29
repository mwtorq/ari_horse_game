import SceneKit
import UIKit

/// Soft HT SoftAdzukiRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdzukiRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADKBlooms(on: root)
        addADKStems(on: root)
        addADKLeaves(on: root)
        addADKBees(on: root)
        addADKDew(on: root)
        addADKGrass(on: root)
        addADKButterfly(on: root)
        addADKStone(on: root)
        addADKSoil(on: root)
        addADKCloth(on: root)
        addADKBase(on: root)
        addADKShadow(on: root)
        polishSoftAdzukiRowMossCrestMaterials(on: root)
    }

    private static func addADKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdzukiRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADKStems(on root: SCNNode) {
        if root.childNode(withName: "htADKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdzukiRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdzukiRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADKBees(on root: SCNNode) {
        if root.childNode(withName: "htADKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdzukiRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADKDew(on root: SCNNode) {
        if root.childNode(withName: "htADKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdzukiRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADKGrass(on root: SCNNode) {
        if root.childNode(withName: "htADKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdzukiRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdzukiRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADKStone(on root: SCNNode) {
        if root.childNode(withName: "htADKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdzukiRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADKSoil(on root: SCNNode) {
        if root.childNode(withName: "htADKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAdzukiRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADKCloth(on root: SCNNode) {
        if root.childNode(withName: "htADKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAdzukiRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADKBase(on root: SCNNode) {
        if root.childNode(withName: "htADKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAdzukiRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADKShadow(on root: SCNNode) {
        if root.childNode(withName: "htADKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAdzukiRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdzukiRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
