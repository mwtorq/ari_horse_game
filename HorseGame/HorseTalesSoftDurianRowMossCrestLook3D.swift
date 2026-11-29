import SceneKit
import UIKit

/// Soft HT SoftDurianRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDurianRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMWBlooms(on: root)
        addAMWStems(on: root)
        addAMWLeaves(on: root)
        addAMWBees(on: root)
        addAMWDew(on: root)
        addAMWGrass(on: root)
        addAMWButterfly(on: root)
        addAMWStone(on: root)
        addAMWSoil(on: root)
        addAMWCloth(on: root)
        addAMWBase(on: root)
        addAMWShadow(on: root)
        polishSoftDurianRowMossCrestMaterials(on: root)
    }

    private static func addAMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDurianRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMWStems(on root: SCNNode) {
        if root.childNode(withName: "htAMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDurianRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDurianRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMWBees(on root: SCNNode) {
        if root.childNode(withName: "htAMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDurianRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMWDew(on root: SCNNode) {
        if root.childNode(withName: "htAMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDurianRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDurianRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDurianRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMWStone(on root: SCNNode) {
        if root.childNode(withName: "htAMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDurianRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDurianRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDurianRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMWBase(on root: SCNNode) {
        if root.childNode(withName: "htAMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDurianRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDurianRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDurianRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
