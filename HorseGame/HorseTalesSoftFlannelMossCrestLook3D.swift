import SceneKit
import UIKit

/// Soft HT SoftFlannelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlannelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZpjBlooms(on: root)
        addZpjStems(on: root)
        addZpjLeaves(on: root)
        addZpjBees(on: root)
        addZpjDew(on: root)
        addZpjGrass(on: root)
        addZpjButterfly(on: root)
        addZpjStone(on: root)
        addZpjSoil(on: root)
        addZpjCloth(on: root)
        addZpjBase(on: root)
        addZpjShadow(on: root)
        polishSoftFlannelMossCrestMaterials(on: root)
    }

    private static func addZpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlannelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpjStems(on root: SCNNode) {
        if root.childNode(withName: "htZpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlannelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlannelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZpjBees(on root: SCNNode) {
        if root.childNode(withName: "htZpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlannelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpjDew(on root: SCNNode) {
        if root.childNode(withName: "htZpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlannelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htZpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlannelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlannelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpjStone(on root: SCNNode) {
        if root.childNode(withName: "htZpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlannelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htZpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlannelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htZpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlannelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpjBase(on root: SCNNode) {
        if root.childNode(withName: "htZpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlannelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htZpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlannelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlannelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
