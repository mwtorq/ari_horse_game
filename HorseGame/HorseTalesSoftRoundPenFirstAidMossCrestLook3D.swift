import SceneKit
import UIKit

/// Soft HT SoftRoundPenFirstAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenFirstAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCKBlooms(on: root)
        addHCKStems(on: root)
        addHCKLeaves(on: root)
        addHCKBees(on: root)
        addHCKDew(on: root)
        addHCKGrass(on: root)
        addHCKButterfly(on: root)
        addHCKStone(on: root)
        addHCKSoil(on: root)
        addHCKCloth(on: root)
        addHCKBase(on: root)
        addHCKShadow(on: root)
        polishSoftRoundPenFirstAidMossCrestMaterials(on: root)
    }

    private static func addHCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenFirstAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCKStems(on root: SCNNode) {
        if root.childNode(withName: "htHCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenFirstAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenFirstAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCKBees(on root: SCNNode) {
        if root.childNode(withName: "htHCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenFirstAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCKDew(on root: SCNNode) {
        if root.childNode(withName: "htHCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenFirstAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenFirstAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenFirstAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCKStone(on root: SCNNode) {
        if root.childNode(withName: "htHCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenFirstAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenFirstAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenFirstAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCKBase(on root: SCNNode) {
        if root.childNode(withName: "htHCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenFirstAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenFirstAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenFirstAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
