import SceneKit
import UIKit

/// Soft HT SoftHawkweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawkweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addHwbBlooms(on: root)
        addHwbStems(on: root)
        addHwbLeaves(on: root)
        addHwbBees(on: root)
        addHwbDew(on: root)
        addHwbGrass(on: root)
        addHwbButterfly(on: root)
        addHwbStone(on: root)
        addHwbSoil(on: root)
        addHwbCloth(on: root)
        addHwbBase(on: root)
        addHwbShadow(on: root)
        polishSoftHawkweedBloomMaterials(on: root)
    }

    private static func addHwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawkweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwbStems(on root: SCNNode) {
        if root.childNode(withName: "htHwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawkweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawkweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHwbBees(on root: SCNNode) {
        if root.childNode(withName: "htHwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawkweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwbDew(on root: SCNNode) {
        if root.childNode(withName: "htHwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawkweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htHwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawkweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawkweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwbStone(on root: SCNNode) {
        if root.childNode(withName: "htHwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawkweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htHwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htHwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwbBase(on root: SCNNode) {
        if root.childNode(withName: "htHwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htHwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawkweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
