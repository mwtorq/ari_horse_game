import SceneKit
import UIKit

/// Soft HT SoftBedrollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBedrollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKqjBlooms(on: root)
        addKqjStems(on: root)
        addKqjLeaves(on: root)
        addKqjBees(on: root)
        addKqjDew(on: root)
        addKqjGrass(on: root)
        addKqjButterfly(on: root)
        addKqjStone(on: root)
        addKqjSoil(on: root)
        addKqjCloth(on: root)
        addKqjBase(on: root)
        addKqjShadow(on: root)
        polishSoftBedrollMossCrestMaterials(on: root)
    }

    private static func addKqjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKqjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBedrollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKqjStems(on root: SCNNode) {
        if root.childNode(withName: "htKqjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBedrollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKqjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKqjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBedrollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKqjBees(on root: SCNNode) {
        if root.childNode(withName: "htKqjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBedrollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKqjDew(on root: SCNNode) {
        if root.childNode(withName: "htKqjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBedrollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKqjGrass(on root: SCNNode) {
        if root.childNode(withName: "htKqjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBedrollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKqjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKqjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBedrollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKqjStone(on root: SCNNode) {
        if root.childNode(withName: "htKqjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBedrollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKqjSoil(on root: SCNNode) {
        if root.childNode(withName: "htKqjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBedrollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKqjCloth(on root: SCNNode) {
        if root.childNode(withName: "htKqjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBedrollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKqjBase(on root: SCNNode) {
        if root.childNode(withName: "htKqjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBedrollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKqjShadow(on root: SCNNode) {
        if root.childNode(withName: "htKqjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKqjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBedrollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBedrollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
