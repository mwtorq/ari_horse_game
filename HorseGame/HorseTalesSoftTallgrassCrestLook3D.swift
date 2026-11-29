import SceneKit
import UIKit

/// Soft HT SoftTallgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTallgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTgcBlooms(on: root)
        addTgcStems(on: root)
        addTgcLeaves(on: root)
        addTgcBees(on: root)
        addTgcDew(on: root)
        addTgcGrass(on: root)
        addTgcButterfly(on: root)
        addTgcStone(on: root)
        addTgcSoil(on: root)
        addTgcCloth(on: root)
        addTgcBase(on: root)
        addTgcShadow(on: root)
        polishSoftTallgrassCrestMaterials(on: root)
    }

    private static func addTgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTallgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTgcStems(on root: SCNNode) {
        if root.childNode(withName: "htTgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTallgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTallgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTgcBees(on root: SCNNode) {
        if root.childNode(withName: "htTgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTallgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTgcDew(on root: SCNNode) {
        if root.childNode(withName: "htTgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTallgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htTgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTallgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTallgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTgcStone(on root: SCNNode) {
        if root.childNode(withName: "htTgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTallgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htTgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTallgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htTgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTallgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTgcBase(on root: SCNNode) {
        if root.childNode(withName: "htTgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTallgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htTgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTallgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTallgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
