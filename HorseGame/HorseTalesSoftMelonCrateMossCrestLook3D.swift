import SceneKit
import UIKit

/// Soft HT SoftMelonCrateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMelonCrateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHtjBlooms(on: root)
        addHtjStems(on: root)
        addHtjLeaves(on: root)
        addHtjBees(on: root)
        addHtjDew(on: root)
        addHtjGrass(on: root)
        addHtjButterfly(on: root)
        addHtjStone(on: root)
        addHtjSoil(on: root)
        addHtjCloth(on: root)
        addHtjBase(on: root)
        addHtjShadow(on: root)
        polishSoftMelonCrateMossCrestMaterials(on: root)
    }

    private static func addHtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMelonCrateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtjStems(on root: SCNNode) {
        if root.childNode(withName: "htHtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMelonCrateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMelonCrateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHtjBees(on root: SCNNode) {
        if root.childNode(withName: "htHtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMelonCrateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtjDew(on root: SCNNode) {
        if root.childNode(withName: "htHtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMelonCrateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htHtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMelonCrateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMelonCrateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHtjStone(on root: SCNNode) {
        if root.childNode(withName: "htHtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMelonCrateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htHtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMelonCrateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htHtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMelonCrateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtjBase(on root: SCNNode) {
        if root.childNode(withName: "htHtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMelonCrateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htHtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHtjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMelonCrateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMelonCrateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
