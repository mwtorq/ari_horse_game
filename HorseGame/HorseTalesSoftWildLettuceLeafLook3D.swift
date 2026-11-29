import SceneKit
import UIKit

/// Soft HT SoftWildLettuceLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildLettuceLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addWllBlooms(on: root)
        addWllStems(on: root)
        addWllLeaves(on: root)
        addWllBees(on: root)
        addWllDew(on: root)
        addWllGrass(on: root)
        addWllButterfly(on: root)
        addWllStone(on: root)
        addWllSoil(on: root)
        addWllCloth(on: root)
        addWllBase(on: root)
        addWllShadow(on: root)
        polishSoftWildLettuceLeafMaterials(on: root)
    }

    private static func addWllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildLettuceLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWllStems(on root: SCNNode) {
        if root.childNode(withName: "htWllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildLettuceLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildLettuceLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWllBees(on root: SCNNode) {
        if root.childNode(withName: "htWllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildLettuceLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWllDew(on root: SCNNode) {
        if root.childNode(withName: "htWllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildLettuceLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWllGrass(on root: SCNNode) {
        if root.childNode(withName: "htWllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildLettuceLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildLettuceLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWllStone(on root: SCNNode) {
        if root.childNode(withName: "htWllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildLettuceLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWllSoil(on root: SCNNode) {
        if root.childNode(withName: "htWllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWllCloth(on root: SCNNode) {
        if root.childNode(withName: "htWllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWllBase(on root: SCNNode) {
        if root.childNode(withName: "htWllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWllShadow(on root: SCNNode) {
        if root.childNode(withName: "htWllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWllShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildLettuceLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildLettuceLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
