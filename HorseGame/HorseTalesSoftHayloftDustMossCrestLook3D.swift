import SceneKit
import UIKit

/// Soft HT SoftHayloftDustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftDustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTWBlooms(on: root)
        addGTWStems(on: root)
        addGTWLeaves(on: root)
        addGTWBees(on: root)
        addGTWDew(on: root)
        addGTWGrass(on: root)
        addGTWButterfly(on: root)
        addGTWStone(on: root)
        addGTWSoil(on: root)
        addGTWCloth(on: root)
        addGTWBase(on: root)
        addGTWShadow(on: root)
        polishSoftHayloftDustMossCrestMaterials(on: root)
    }

    private static func addGTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftDustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTWStems(on root: SCNNode) {
        if root.childNode(withName: "htGTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftDustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftDustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTWBees(on root: SCNNode) {
        if root.childNode(withName: "htGTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftDustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTWDew(on root: SCNNode) {
        if root.childNode(withName: "htGTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftDustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftDustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftDustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTWStone(on root: SCNNode) {
        if root.childNode(withName: "htGTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftDustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftDustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftDustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTWBase(on root: SCNNode) {
        if root.childNode(withName: "htGTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftDustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftDustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftDustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
