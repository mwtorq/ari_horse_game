import SceneKit
import UIKit

/// Soft HT SoftStableSmokeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSmokeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRWBlooms(on: root)
        addGRWStems(on: root)
        addGRWLeaves(on: root)
        addGRWBees(on: root)
        addGRWDew(on: root)
        addGRWGrass(on: root)
        addGRWButterfly(on: root)
        addGRWStone(on: root)
        addGRWSoil(on: root)
        addGRWCloth(on: root)
        addGRWBase(on: root)
        addGRWShadow(on: root)
        polishSoftStableSmokeMossCrestMaterials(on: root)
    }

    private static func addGRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSmokeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRWStems(on root: SCNNode) {
        if root.childNode(withName: "htGRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSmokeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSmokeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRWBees(on root: SCNNode) {
        if root.childNode(withName: "htGRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSmokeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRWDew(on root: SCNNode) {
        if root.childNode(withName: "htGRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSmokeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSmokeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSmokeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRWStone(on root: SCNNode) {
        if root.childNode(withName: "htGRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSmokeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSmokeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSmokeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRWBase(on root: SCNNode) {
        if root.childNode(withName: "htGRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSmokeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableSmokeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSmokeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
