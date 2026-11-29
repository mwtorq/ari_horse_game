import SceneKit
import UIKit

/// Soft HT SoftMarketStallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarketStallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPtjBlooms(on: root)
        addPtjStems(on: root)
        addPtjLeaves(on: root)
        addPtjBees(on: root)
        addPtjDew(on: root)
        addPtjGrass(on: root)
        addPtjButterfly(on: root)
        addPtjStone(on: root)
        addPtjSoil(on: root)
        addPtjCloth(on: root)
        addPtjBase(on: root)
        addPtjShadow(on: root)
        polishSoftMarketStallMossCrestMaterials(on: root)
    }

    private static func addPtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarketStallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtjStems(on root: SCNNode) {
        if root.childNode(withName: "htPtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarketStallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarketStallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtjBees(on root: SCNNode) {
        if root.childNode(withName: "htPtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarketStallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtjDew(on root: SCNNode) {
        if root.childNode(withName: "htPtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarketStallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarketStallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarketStallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtjStone(on root: SCNNode) {
        if root.childNode(withName: "htPtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarketStallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarketStallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarketStallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtjBase(on root: SCNNode) {
        if root.childNode(withName: "htPtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarketStallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMarketStallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarketStallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
