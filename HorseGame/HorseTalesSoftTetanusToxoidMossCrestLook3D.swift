import SceneKit
import UIKit

/// Soft HT SoftTetanusToxoidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTetanusToxoidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKKBlooms(on: root)
        addCKKStems(on: root)
        addCKKLeaves(on: root)
        addCKKBees(on: root)
        addCKKDew(on: root)
        addCKKGrass(on: root)
        addCKKButterfly(on: root)
        addCKKStone(on: root)
        addCKKSoil(on: root)
        addCKKCloth(on: root)
        addCKKBase(on: root)
        addCKKShadow(on: root)
        polishSoftTetanusToxoidMossCrestMaterials(on: root)
    }

    private static func addCKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTetanusToxoidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKKStems(on root: SCNNode) {
        if root.childNode(withName: "htCKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTetanusToxoidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTetanusToxoidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKKBees(on root: SCNNode) {
        if root.childNode(withName: "htCKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTetanusToxoidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKKDew(on root: SCNNode) {
        if root.childNode(withName: "htCKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTetanusToxoidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTetanusToxoidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTetanusToxoidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKKStone(on root: SCNNode) {
        if root.childNode(withName: "htCKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTetanusToxoidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTetanusToxoidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTetanusToxoidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKKBase(on root: SCNNode) {
        if root.childNode(withName: "htCKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTetanusToxoidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKKShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTetanusToxoidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTetanusToxoidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
