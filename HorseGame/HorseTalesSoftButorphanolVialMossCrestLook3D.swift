import SceneKit
import UIKit

/// Soft HT SoftButorphanolVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButorphanolVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHKBlooms(on: root)
        addGHKStems(on: root)
        addGHKLeaves(on: root)
        addGHKBees(on: root)
        addGHKDew(on: root)
        addGHKGrass(on: root)
        addGHKButterfly(on: root)
        addGHKStone(on: root)
        addGHKSoil(on: root)
        addGHKCloth(on: root)
        addGHKBase(on: root)
        addGHKShadow(on: root)
        polishSoftButorphanolVialMossCrestMaterials(on: root)
    }

    private static func addGHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softButorphanolVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHKStems(on root: SCNNode) {
        if root.childNode(withName: "htGHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softButorphanolVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softButorphanolVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHKBees(on root: SCNNode) {
        if root.childNode(withName: "htGHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softButorphanolVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHKDew(on root: SCNNode) {
        if root.childNode(withName: "htGHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softButorphanolVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softButorphanolVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softButorphanolVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHKStone(on root: SCNNode) {
        if root.childNode(withName: "htGHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softButorphanolVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButorphanolVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButorphanolVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHKBase(on root: SCNNode) {
        if root.childNode(withName: "htGHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButorphanolVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softButorphanolVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButorphanolVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
