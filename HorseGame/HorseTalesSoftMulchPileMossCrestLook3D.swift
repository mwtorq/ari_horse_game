import SceneKit
import UIKit

/// Soft HT SoftMulchPileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulchPileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKwiBlooms(on: root)
        addKwiStems(on: root)
        addKwiLeaves(on: root)
        addKwiBees(on: root)
        addKwiDew(on: root)
        addKwiGrass(on: root)
        addKwiButterfly(on: root)
        addKwiStone(on: root)
        addKwiSoil(on: root)
        addKwiCloth(on: root)
        addKwiBase(on: root)
        addKwiShadow(on: root)
        polishSoftMulchPileMossCrestMaterials(on: root)
    }

    private static func addKwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulchPileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwiStems(on root: SCNNode) {
        if root.childNode(withName: "htKwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulchPileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulchPileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKwiBees(on root: SCNNode) {
        if root.childNode(withName: "htKwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulchPileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwiDew(on root: SCNNode) {
        if root.childNode(withName: "htKwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulchPileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulchPileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulchPileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKwiStone(on root: SCNNode) {
        if root.childNode(withName: "htKwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulchPileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMulchPileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMulchPileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwiBase(on root: SCNNode) {
        if root.childNode(withName: "htKwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMulchPileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKwiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMulchPileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulchPileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
