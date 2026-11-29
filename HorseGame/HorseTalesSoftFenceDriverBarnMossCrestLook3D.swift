import SceneKit
import UIKit

/// Soft HT SoftFenceDriverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceDriverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVYBlooms(on: root)
        addGVYStems(on: root)
        addGVYLeaves(on: root)
        addGVYBees(on: root)
        addGVYDew(on: root)
        addGVYGrass(on: root)
        addGVYButterfly(on: root)
        addGVYStone(on: root)
        addGVYSoil(on: root)
        addGVYCloth(on: root)
        addGVYBase(on: root)
        addGVYShadow(on: root)
        polishSoftFenceDriverBarnMossCrestMaterials(on: root)
    }

    private static func addGVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceDriverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVYStems(on root: SCNNode) {
        if root.childNode(withName: "htGVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceDriverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceDriverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVYBees(on root: SCNNode) {
        if root.childNode(withName: "htGVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceDriverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVYDew(on root: SCNNode) {
        if root.childNode(withName: "htGVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceDriverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceDriverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceDriverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVYStone(on root: SCNNode) {
        if root.childNode(withName: "htGVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceDriverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceDriverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceDriverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVYBase(on root: SCNNode) {
        if root.childNode(withName: "htGVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceDriverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFenceDriverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceDriverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
