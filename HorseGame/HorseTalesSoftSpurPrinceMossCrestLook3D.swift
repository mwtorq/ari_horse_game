import SceneKit
import UIKit

/// Soft HT SoftSpurPrinceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurPrinceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBKBlooms(on: root)
        addIBKStems(on: root)
        addIBKLeaves(on: root)
        addIBKBees(on: root)
        addIBKDew(on: root)
        addIBKGrass(on: root)
        addIBKButterfly(on: root)
        addIBKStone(on: root)
        addIBKSoil(on: root)
        addIBKCloth(on: root)
        addIBKBase(on: root)
        addIBKShadow(on: root)
        polishSoftSpurPrinceMossCrestMaterials(on: root)
    }

    private static func addIBKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurPrinceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBKStems(on root: SCNNode) {
        if root.childNode(withName: "htIBKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurPrinceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurPrinceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBKBees(on root: SCNNode) {
        if root.childNode(withName: "htIBKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurPrinceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBKDew(on root: SCNNode) {
        if root.childNode(withName: "htIBKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurPrinceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurPrinceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurPrinceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBKStone(on root: SCNNode) {
        if root.childNode(withName: "htIBKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurPrinceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurPrinceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurPrinceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBKBase(on root: SCNNode) {
        if root.childNode(withName: "htIBKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurPrinceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurPrinceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurPrinceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
