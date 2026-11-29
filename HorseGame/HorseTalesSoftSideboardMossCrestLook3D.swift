import SceneKit
import UIKit

/// Soft HT SoftSideboardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideboardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBKBlooms(on: root)
        addCBKStems(on: root)
        addCBKLeaves(on: root)
        addCBKBees(on: root)
        addCBKDew(on: root)
        addCBKGrass(on: root)
        addCBKButterfly(on: root)
        addCBKStone(on: root)
        addCBKSoil(on: root)
        addCBKCloth(on: root)
        addCBKBase(on: root)
        addCBKShadow(on: root)
        polishSoftSideboardMossCrestMaterials(on: root)
    }

    private static func addCBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideboardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBKStems(on root: SCNNode) {
        if root.childNode(withName: "htCBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideboardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideboardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBKBees(on root: SCNNode) {
        if root.childNode(withName: "htCBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideboardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBKDew(on root: SCNNode) {
        if root.childNode(withName: "htCBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideboardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideboardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideboardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBKStone(on root: SCNNode) {
        if root.childNode(withName: "htCBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideboardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideboardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideboardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBKBase(on root: SCNNode) {
        if root.childNode(withName: "htCBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideboardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSideboardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideboardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
