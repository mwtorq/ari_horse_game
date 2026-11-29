import SceneKit
import UIKit

/// Soft HT SoftCalicoAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalicoAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCacBlooms(on: root)
        addCacStems(on: root)
        addCacLeaves(on: root)
        addCacBees(on: root)
        addCacDew(on: root)
        addCacGrass(on: root)
        addCacButterfly(on: root)
        addCacStone(on: root)
        addCacSoil(on: root)
        addCacCloth(on: root)
        addCacBase(on: root)
        addCacShadow(on: root)
        polishSoftCalicoAsterCrestMaterials(on: root)
    }

    private static func addCacBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCacBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalicoAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCacStems(on root: SCNNode) {
        if root.childNode(withName: "htCacStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalicoAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCacLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCacLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalicoAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCacBees(on root: SCNNode) {
        if root.childNode(withName: "htCacBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalicoAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCacDew(on root: SCNNode) {
        if root.childNode(withName: "htCacDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalicoAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCacGrass(on root: SCNNode) {
        if root.childNode(withName: "htCacGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalicoAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCacButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCacButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalicoAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCacStone(on root: SCNNode) {
        if root.childNode(withName: "htCacStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalicoAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCacSoil(on root: SCNNode) {
        if root.childNode(withName: "htCacSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCacCloth(on root: SCNNode) {
        if root.childNode(withName: "htCacCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCacBase(on root: SCNNode) {
        if root.childNode(withName: "htCacBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCacShadow(on root: SCNNode) {
        if root.childNode(withName: "htCacShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCacShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCalicoAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalicoAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
