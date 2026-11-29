import SceneKit
import UIKit

/// Soft HT SoftWashRackGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFVBlooms(on: root)
        addHFVStems(on: root)
        addHFVLeaves(on: root)
        addHFVBees(on: root)
        addHFVDew(on: root)
        addHFVGrass(on: root)
        addHFVButterfly(on: root)
        addHFVStone(on: root)
        addHFVSoil(on: root)
        addHFVCloth(on: root)
        addHFVBase(on: root)
        addHFVShadow(on: root)
        polishSoftWashRackGloveMossCrestMaterials(on: root)
    }

    private static func addHFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFVStems(on root: SCNNode) {
        if root.childNode(withName: "htHFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFVBees(on root: SCNNode) {
        if root.childNode(withName: "htHFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFVDew(on root: SCNNode) {
        if root.childNode(withName: "htHFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFVStone(on root: SCNNode) {
        if root.childNode(withName: "htHFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFVBase(on root: SCNNode) {
        if root.childNode(withName: "htHFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
