import SceneKit
import UIKit

/// Soft HT SoftLedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLedBlooms(on: root)
        addLedStems(on: root)
        addLedLeaves(on: root)
        addLedBees(on: root)
        addLedDew(on: root)
        addLedGrass(on: root)
        addLedButterfly(on: root)
        addLedStone(on: root)
        addLedSoil(on: root)
        addLedCloth(on: root)
        addLedBase(on: root)
        addLedShadow(on: root)
        polishSoftLedgeMossCrestMaterials(on: root)
    }

    private static func addLedBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLedBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLedStems(on root: SCNNode) {
        if root.childNode(withName: "htLedStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLedLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLedLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLedBees(on root: SCNNode) {
        if root.childNode(withName: "htLedBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLedDew(on root: SCNNode) {
        if root.childNode(withName: "htLedDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLedGrass(on root: SCNNode) {
        if root.childNode(withName: "htLedGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLedButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLedButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLedStone(on root: SCNNode) {
        if root.childNode(withName: "htLedStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLedSoil(on root: SCNNode) {
        if root.childNode(withName: "htLedSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLedCloth(on root: SCNNode) {
        if root.childNode(withName: "htLedCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLedBase(on root: SCNNode) {
        if root.childNode(withName: "htLedBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLedShadow(on root: SCNNode) {
        if root.childNode(withName: "htLedShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLedShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
