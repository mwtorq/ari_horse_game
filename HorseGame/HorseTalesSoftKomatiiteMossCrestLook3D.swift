import SceneKit
import UIKit

/// Soft HT SoftKomatiiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKomatiiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCwiBlooms(on: root)
        addCwiStems(on: root)
        addCwiLeaves(on: root)
        addCwiBees(on: root)
        addCwiDew(on: root)
        addCwiGrass(on: root)
        addCwiButterfly(on: root)
        addCwiStone(on: root)
        addCwiSoil(on: root)
        addCwiCloth(on: root)
        addCwiBase(on: root)
        addCwiShadow(on: root)
        polishSoftKomatiiteMossCrestMaterials(on: root)
    }

    private static func addCwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softKomatiiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwiStems(on root: SCNNode) {
        if root.childNode(withName: "htCwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softKomatiiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softKomatiiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwiBees(on root: SCNNode) {
        if root.childNode(withName: "htCwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softKomatiiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwiDew(on root: SCNNode) {
        if root.childNode(withName: "htCwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softKomatiiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softKomatiiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softKomatiiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwiStone(on root: SCNNode) {
        if root.childNode(withName: "htCwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softKomatiiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKomatiiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKomatiiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwiBase(on root: SCNNode) {
        if root.childNode(withName: "htCwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKomatiiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKomatiiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKomatiiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
