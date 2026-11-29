import SceneKit
import UIKit

/// Soft HT SoftGlobeStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlobeStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAtkBlooms(on: root)
        addAtkStems(on: root)
        addAtkLeaves(on: root)
        addAtkBees(on: root)
        addAtkDew(on: root)
        addAtkGrass(on: root)
        addAtkButterfly(on: root)
        addAtkStone(on: root)
        addAtkSoil(on: root)
        addAtkCloth(on: root)
        addAtkBase(on: root)
        addAtkShadow(on: root)
        polishSoftGlobeStandMossCrestMaterials(on: root)
    }

    private static func addAtkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAtkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlobeStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtkStems(on root: SCNNode) {
        if root.childNode(withName: "htAtkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlobeStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAtkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAtkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlobeStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAtkBees(on root: SCNNode) {
        if root.childNode(withName: "htAtkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlobeStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtkDew(on root: SCNNode) {
        if root.childNode(withName: "htAtkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlobeStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAtkGrass(on root: SCNNode) {
        if root.childNode(withName: "htAtkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlobeStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAtkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAtkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlobeStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtkStone(on root: SCNNode) {
        if root.childNode(withName: "htAtkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlobeStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAtkSoil(on root: SCNNode) {
        if root.childNode(withName: "htAtkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlobeStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtkCloth(on root: SCNNode) {
        if root.childNode(withName: "htAtkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlobeStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtkBase(on root: SCNNode) {
        if root.childNode(withName: "htAtkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlobeStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtkShadow(on root: SCNNode) {
        if root.childNode(withName: "htAtkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtkShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlobeStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlobeStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
