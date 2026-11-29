import SceneKit
import UIKit

/// Soft HT SoftWhiskSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiskSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVKBlooms(on: root)
        addDVKStems(on: root)
        addDVKLeaves(on: root)
        addDVKBees(on: root)
        addDVKDew(on: root)
        addDVKGrass(on: root)
        addDVKButterfly(on: root)
        addDVKStone(on: root)
        addDVKSoil(on: root)
        addDVKCloth(on: root)
        addDVKBase(on: root)
        addDVKShadow(on: root)
        polishSoftWhiskSetMossCrestMaterials(on: root)
    }

    private static func addDVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiskSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVKStems(on root: SCNNode) {
        if root.childNode(withName: "htDVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiskSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiskSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVKBees(on root: SCNNode) {
        if root.childNode(withName: "htDVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiskSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVKDew(on root: SCNNode) {
        if root.childNode(withName: "htDVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiskSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiskSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiskSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVKStone(on root: SCNNode) {
        if root.childNode(withName: "htDVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiskSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVKBase(on root: SCNNode) {
        if root.childNode(withName: "htDVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiskSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiskSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
