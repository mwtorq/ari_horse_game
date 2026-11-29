import SceneKit
import UIKit

/// Soft HT SoftLungeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXjwBlooms(on: root)
        addXjwStems(on: root)
        addXjwLeaves(on: root)
        addXjwBees(on: root)
        addXjwDew(on: root)
        addXjwGrass(on: root)
        addXjwButterfly(on: root)
        addXjwStone(on: root)
        addXjwSoil(on: root)
        addXjwCloth(on: root)
        addXjwBase(on: root)
        addXjwShadow(on: root)
        polishSoftLungeMossCrestMaterials(on: root)
    }

    private static func addXjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXjwStems(on root: SCNNode) {
        if root.childNode(withName: "htXjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXjwBees(on root: SCNNode) {
        if root.childNode(withName: "htXjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXjwDew(on root: SCNNode) {
        if root.childNode(withName: "htXjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXjwStone(on root: SCNNode) {
        if root.childNode(withName: "htXjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXjwBase(on root: SCNNode) {
        if root.childNode(withName: "htXjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXjwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLungeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
