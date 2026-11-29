import SceneKit
import UIKit

/// Soft HT SoftSodaStrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSodaStrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCgyBlooms(on: root)
        addCgyStems(on: root)
        addCgyLeaves(on: root)
        addCgyBees(on: root)
        addCgyDew(on: root)
        addCgyGrass(on: root)
        addCgyButterfly(on: root)
        addCgyStone(on: root)
        addCgySoil(on: root)
        addCgyCloth(on: root)
        addCgyBase(on: root)
        addCgyShadow(on: root)
        polishSoftSodaStrawMossCrestMaterials(on: root)
    }

    private static func addCgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSodaStrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCgyStems(on root: SCNNode) {
        if root.childNode(withName: "htCgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSodaStrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSodaStrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCgyBees(on root: SCNNode) {
        if root.childNode(withName: "htCgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSodaStrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCgyDew(on root: SCNNode) {
        if root.childNode(withName: "htCgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSodaStrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSodaStrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSodaStrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCgyStone(on root: SCNNode) {
        if root.childNode(withName: "htCgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSodaStrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCgySoil(on root: SCNNode) {
        if root.childNode(withName: "htCgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSodaStrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSodaStrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCgyBase(on root: SCNNode) {
        if root.childNode(withName: "htCgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSodaStrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCgyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSodaStrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSodaStrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
