import SceneKit
import UIKit

/// Soft HT SoftPlasticMalletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasticMalletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAKBlooms(on: root)
        addDAKStems(on: root)
        addDAKLeaves(on: root)
        addDAKBees(on: root)
        addDAKDew(on: root)
        addDAKGrass(on: root)
        addDAKButterfly(on: root)
        addDAKStone(on: root)
        addDAKSoil(on: root)
        addDAKCloth(on: root)
        addDAKBase(on: root)
        addDAKShadow(on: root)
        polishSoftPlasticMalletMossCrestMaterials(on: root)
    }

    private static func addDAKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasticMalletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAKStems(on root: SCNNode) {
        if root.childNode(withName: "htDAKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasticMalletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasticMalletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAKBees(on root: SCNNode) {
        if root.childNode(withName: "htDAKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasticMalletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAKDew(on root: SCNNode) {
        if root.childNode(withName: "htDAKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasticMalletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasticMalletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasticMalletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAKStone(on root: SCNNode) {
        if root.childNode(withName: "htDAKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasticMalletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticMalletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticMalletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAKBase(on root: SCNNode) {
        if root.childNode(withName: "htDAKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticMalletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlasticMalletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasticMalletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
