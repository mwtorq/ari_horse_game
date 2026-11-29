import SceneKit
import UIKit

/// Soft HT SoftDeerBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeerBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWiqBlooms(on: root)
        addWiqStems(on: root)
        addWiqLeaves(on: root)
        addWiqBees(on: root)
        addWiqDew(on: root)
        addWiqGrass(on: root)
        addWiqButterfly(on: root)
        addWiqStone(on: root)
        addWiqSoil(on: root)
        addWiqCloth(on: root)
        addWiqBase(on: root)
        addWiqShadow(on: root)
        polishSoftDeerBedMossCrestMaterials(on: root)
    }

    private static func addWiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeerBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiqStems(on root: SCNNode) {
        if root.childNode(withName: "htWiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeerBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeerBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWiqBees(on root: SCNNode) {
        if root.childNode(withName: "htWiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeerBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiqDew(on root: SCNNode) {
        if root.childNode(withName: "htWiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeerBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeerBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeerBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWiqStone(on root: SCNNode) {
        if root.childNode(withName: "htWiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeerBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeerBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeerBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiqBase(on root: SCNNode) {
        if root.childNode(withName: "htWiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeerBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWiqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeerBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeerBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
