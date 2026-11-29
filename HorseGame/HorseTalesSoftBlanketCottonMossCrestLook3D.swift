import SceneKit
import UIKit

/// Soft HT SoftBlanketCottonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketCottonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQNBlooms(on: root)
        addHQNStems(on: root)
        addHQNLeaves(on: root)
        addHQNBees(on: root)
        addHQNDew(on: root)
        addHQNGrass(on: root)
        addHQNButterfly(on: root)
        addHQNStone(on: root)
        addHQNSoil(on: root)
        addHQNCloth(on: root)
        addHQNBase(on: root)
        addHQNShadow(on: root)
        polishSoftBlanketCottonMossCrestMaterials(on: root)
    }

    private static func addHQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketCottonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQNStems(on root: SCNNode) {
        if root.childNode(withName: "htHQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketCottonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketCottonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQNBees(on root: SCNNode) {
        if root.childNode(withName: "htHQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketCottonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQNDew(on root: SCNNode) {
        if root.childNode(withName: "htHQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketCottonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketCottonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketCottonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQNStone(on root: SCNNode) {
        if root.childNode(withName: "htHQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketCottonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCottonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCottonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQNBase(on root: SCNNode) {
        if root.childNode(withName: "htHQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCottonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCottonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketCottonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
