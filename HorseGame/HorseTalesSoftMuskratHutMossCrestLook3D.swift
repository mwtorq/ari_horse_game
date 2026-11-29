import SceneKit
import UIKit

/// Soft HT SoftMuskratHutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuskratHutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQiqBlooms(on: root)
        addQiqStems(on: root)
        addQiqLeaves(on: root)
        addQiqBees(on: root)
        addQiqDew(on: root)
        addQiqGrass(on: root)
        addQiqButterfly(on: root)
        addQiqStone(on: root)
        addQiqSoil(on: root)
        addQiqCloth(on: root)
        addQiqBase(on: root)
        addQiqShadow(on: root)
        polishSoftMuskratHutMossCrestMaterials(on: root)
    }

    private static func addQiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuskratHutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQiqStems(on root: SCNNode) {
        if root.childNode(withName: "htQiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuskratHutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuskratHutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQiqBees(on root: SCNNode) {
        if root.childNode(withName: "htQiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuskratHutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQiqDew(on root: SCNNode) {
        if root.childNode(withName: "htQiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuskratHutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htQiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuskratHutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuskratHutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQiqStone(on root: SCNNode) {
        if root.childNode(withName: "htQiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuskratHutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htQiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMuskratHutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htQiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMuskratHutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQiqBase(on root: SCNNode) {
        if root.childNode(withName: "htQiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMuskratHutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htQiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQiqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMuskratHutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuskratHutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
