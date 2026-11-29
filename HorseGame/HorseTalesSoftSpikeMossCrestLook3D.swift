import SceneKit
import UIKit

/// Soft HT SoftSpikeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpikeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZaaBlooms(on: root)
        addZaaStems(on: root)
        addZaaLeaves(on: root)
        addZaaBees(on: root)
        addZaaDew(on: root)
        addZaaGrass(on: root)
        addZaaButterfly(on: root)
        addZaaStone(on: root)
        addZaaSoil(on: root)
        addZaaCloth(on: root)
        addZaaBase(on: root)
        addZaaShadow(on: root)
        polishSoftSpikeMossCrestMaterials(on: root)
    }

    private static func addZaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpikeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaaStems(on root: SCNNode) {
        if root.childNode(withName: "htZaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpikeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpikeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZaaBees(on root: SCNNode) {
        if root.childNode(withName: "htZaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpikeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaaDew(on root: SCNNode) {
        if root.childNode(withName: "htZaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpikeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htZaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpikeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpikeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaaStone(on root: SCNNode) {
        if root.childNode(withName: "htZaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpikeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htZaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpikeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htZaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpikeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaaBase(on root: SCNNode) {
        if root.childNode(withName: "htZaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpikeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htZaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpikeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpikeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
