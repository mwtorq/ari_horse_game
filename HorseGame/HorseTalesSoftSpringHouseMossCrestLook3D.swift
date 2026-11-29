import SceneKit
import UIKit

/// Soft HT SoftSpringHouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringHouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARKBlooms(on: root)
        addARKStems(on: root)
        addARKLeaves(on: root)
        addARKBees(on: root)
        addARKDew(on: root)
        addARKGrass(on: root)
        addARKButterfly(on: root)
        addARKStone(on: root)
        addARKSoil(on: root)
        addARKCloth(on: root)
        addARKBase(on: root)
        addARKShadow(on: root)
        polishSoftSpringHouseMossCrestMaterials(on: root)
    }

    private static func addARKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringHouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARKStems(on root: SCNNode) {
        if root.childNode(withName: "htARKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringHouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringHouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARKBees(on root: SCNNode) {
        if root.childNode(withName: "htARKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringHouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARKDew(on root: SCNNode) {
        if root.childNode(withName: "htARKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringHouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARKGrass(on root: SCNNode) {
        if root.childNode(withName: "htARKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringHouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringHouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARKStone(on root: SCNNode) {
        if root.childNode(withName: "htARKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringHouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARKSoil(on root: SCNNode) {
        if root.childNode(withName: "htARKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARKCloth(on root: SCNNode) {
        if root.childNode(withName: "htARKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARKBase(on root: SCNNode) {
        if root.childNode(withName: "htARKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARKShadow(on root: SCNNode) {
        if root.childNode(withName: "htARKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpringHouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringHouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
