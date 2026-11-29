import SceneKit
import UIKit

/// Soft HT SoftBasilRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasilRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHKBlooms(on: root)
        addAHKStems(on: root)
        addAHKLeaves(on: root)
        addAHKBees(on: root)
        addAHKDew(on: root)
        addAHKGrass(on: root)
        addAHKButterfly(on: root)
        addAHKStone(on: root)
        addAHKSoil(on: root)
        addAHKCloth(on: root)
        addAHKBase(on: root)
        addAHKShadow(on: root)
        polishSoftBasilRowMossCrestMaterials(on: root)
    }

    private static func addAHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasilRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHKStems(on root: SCNNode) {
        if root.childNode(withName: "htAHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasilRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasilRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHKBees(on root: SCNNode) {
        if root.childNode(withName: "htAHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasilRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHKDew(on root: SCNNode) {
        if root.childNode(withName: "htAHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasilRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasilRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasilRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHKStone(on root: SCNNode) {
        if root.childNode(withName: "htAHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasilRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHKBase(on root: SCNNode) {
        if root.childNode(withName: "htAHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasilRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
