import SceneKit
import UIKit

/// Soft HT SoftSapodillaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSapodillaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANKBlooms(on: root)
        addANKStems(on: root)
        addANKLeaves(on: root)
        addANKBees(on: root)
        addANKDew(on: root)
        addANKGrass(on: root)
        addANKButterfly(on: root)
        addANKStone(on: root)
        addANKSoil(on: root)
        addANKCloth(on: root)
        addANKBase(on: root)
        addANKShadow(on: root)
        polishSoftSapodillaRowMossCrestMaterials(on: root)
    }

    private static func addANKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSapodillaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANKStems(on root: SCNNode) {
        if root.childNode(withName: "htANKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSapodillaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSapodillaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANKBees(on root: SCNNode) {
        if root.childNode(withName: "htANKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSapodillaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANKDew(on root: SCNNode) {
        if root.childNode(withName: "htANKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSapodillaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANKGrass(on root: SCNNode) {
        if root.childNode(withName: "htANKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSapodillaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSapodillaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANKStone(on root: SCNNode) {
        if root.childNode(withName: "htANKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSapodillaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANKSoil(on root: SCNNode) {
        if root.childNode(withName: "htANKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSapodillaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANKCloth(on root: SCNNode) {
        if root.childNode(withName: "htANKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSapodillaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANKBase(on root: SCNNode) {
        if root.childNode(withName: "htANKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSapodillaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANKShadow(on root: SCNNode) {
        if root.childNode(withName: "htANKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSapodillaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSapodillaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
