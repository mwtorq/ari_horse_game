import SceneKit
import UIKit

/// Soft HT SoftWildLettuceBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildLettuceBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addWlbBlooms(on: root)
        addWlbStems(on: root)
        addWlbLeaves(on: root)
        addWlbBees(on: root)
        addWlbDew(on: root)
        addWlbGrass(on: root)
        addWlbButterfly(on: root)
        addWlbStone(on: root)
        addWlbSoil(on: root)
        addWlbCloth(on: root)
        addWlbBase(on: root)
        addWlbShadow(on: root)
        polishSoftWildLettuceBloomMaterials(on: root)
    }

    private static func addWlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildLettuceBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWlbStems(on root: SCNNode) {
        if root.childNode(withName: "htWlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildLettuceBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildLettuceBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWlbBees(on root: SCNNode) {
        if root.childNode(withName: "htWlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildLettuceBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWlbDew(on root: SCNNode) {
        if root.childNode(withName: "htWlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildLettuceBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htWlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildLettuceBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildLettuceBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWlbStone(on root: SCNNode) {
        if root.childNode(withName: "htWlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildLettuceBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htWlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htWlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWlbBase(on root: SCNNode) {
        if root.childNode(withName: "htWlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htWlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWlbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildLettuceBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
