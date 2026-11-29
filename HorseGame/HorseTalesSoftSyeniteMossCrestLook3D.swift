import SceneKit
import UIKit

/// Soft HT SoftSyeniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSyeniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWwiBlooms(on: root)
        addWwiStems(on: root)
        addWwiLeaves(on: root)
        addWwiBees(on: root)
        addWwiDew(on: root)
        addWwiGrass(on: root)
        addWwiButterfly(on: root)
        addWwiStone(on: root)
        addWwiSoil(on: root)
        addWwiCloth(on: root)
        addWwiBase(on: root)
        addWwiShadow(on: root)
        polishSoftSyeniteMossCrestMaterials(on: root)
    }

    private static func addWwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSyeniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWwiStems(on root: SCNNode) {
        if root.childNode(withName: "htWwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSyeniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSyeniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWwiBees(on root: SCNNode) {
        if root.childNode(withName: "htWwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSyeniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWwiDew(on root: SCNNode) {
        if root.childNode(withName: "htWwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSyeniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSyeniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSyeniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWwiStone(on root: SCNNode) {
        if root.childNode(withName: "htWwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSyeniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSyeniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSyeniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWwiBase(on root: SCNNode) {
        if root.childNode(withName: "htWwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSyeniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWwiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSyeniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSyeniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
