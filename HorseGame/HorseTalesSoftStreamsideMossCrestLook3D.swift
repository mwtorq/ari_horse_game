import SceneKit
import UIKit

/// Soft HT SoftStreamsideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStreamsideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKpiBlooms(on: root)
        addKpiStems(on: root)
        addKpiLeaves(on: root)
        addKpiBees(on: root)
        addKpiDew(on: root)
        addKpiGrass(on: root)
        addKpiButterfly(on: root)
        addKpiStone(on: root)
        addKpiSoil(on: root)
        addKpiCloth(on: root)
        addKpiBase(on: root)
        addKpiShadow(on: root)
        polishSoftStreamsideMossCrestMaterials(on: root)
    }

    private static func addKpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStreamsideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKpiStems(on root: SCNNode) {
        if root.childNode(withName: "htKpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStreamsideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStreamsideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKpiBees(on root: SCNNode) {
        if root.childNode(withName: "htKpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStreamsideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKpiDew(on root: SCNNode) {
        if root.childNode(withName: "htKpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStreamsideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStreamsideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStreamsideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKpiStone(on root: SCNNode) {
        if root.childNode(withName: "htKpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStreamsideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStreamsideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStreamsideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKpiBase(on root: SCNNode) {
        if root.childNode(withName: "htKpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStreamsideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKpiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStreamsideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStreamsideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
