import SceneKit
import UIKit

/// Soft HT SoftSeedFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeedFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmjBlooms(on: root)
        addGmjStems(on: root)
        addGmjLeaves(on: root)
        addGmjBees(on: root)
        addGmjDew(on: root)
        addGmjGrass(on: root)
        addGmjButterfly(on: root)
        addGmjStone(on: root)
        addGmjSoil(on: root)
        addGmjCloth(on: root)
        addGmjBase(on: root)
        addGmjShadow(on: root)
        polishSoftSeedFossilMossCrestMaterials(on: root)
    }

    private static func addGmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeedFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmjStems(on root: SCNNode) {
        if root.childNode(withName: "htGmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeedFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeedFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmjBees(on root: SCNNode) {
        if root.childNode(withName: "htGmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeedFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmjDew(on root: SCNNode) {
        if root.childNode(withName: "htGmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeedFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeedFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeedFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmjStone(on root: SCNNode) {
        if root.childNode(withName: "htGmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeedFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeedFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeedFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmjBase(on root: SCNNode) {
        if root.childNode(withName: "htGmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeedFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeedFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeedFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
