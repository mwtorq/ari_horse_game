import SceneKit
import UIKit

/// Soft HT SoftFloorJackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFloorJackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECKBlooms(on: root)
        addECKStems(on: root)
        addECKLeaves(on: root)
        addECKBees(on: root)
        addECKDew(on: root)
        addECKGrass(on: root)
        addECKButterfly(on: root)
        addECKStone(on: root)
        addECKSoil(on: root)
        addECKCloth(on: root)
        addECKBase(on: root)
        addECKShadow(on: root)
        polishSoftFloorJackMossCrestMaterials(on: root)
    }

    private static func addECKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFloorJackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECKStems(on root: SCNNode) {
        if root.childNode(withName: "htECKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFloorJackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFloorJackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECKBees(on root: SCNNode) {
        if root.childNode(withName: "htECKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFloorJackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECKDew(on root: SCNNode) {
        if root.childNode(withName: "htECKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFloorJackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECKGrass(on root: SCNNode) {
        if root.childNode(withName: "htECKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFloorJackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFloorJackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECKStone(on root: SCNNode) {
        if root.childNode(withName: "htECKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFloorJackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECKSoil(on root: SCNNode) {
        if root.childNode(withName: "htECKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloorJackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECKCloth(on root: SCNNode) {
        if root.childNode(withName: "htECKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloorJackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECKBase(on root: SCNNode) {
        if root.childNode(withName: "htECKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloorJackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECKShadow(on root: SCNNode) {
        if root.childNode(withName: "htECKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFloorJackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFloorJackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
