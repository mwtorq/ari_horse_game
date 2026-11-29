import SceneKit
import UIKit

/// Soft HT SoftLeveeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeveeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGimBlooms(on: root)
        addGimStems(on: root)
        addGimLeaves(on: root)
        addGimBees(on: root)
        addGimDew(on: root)
        addGimGrass(on: root)
        addGimButterfly(on: root)
        addGimStone(on: root)
        addGimSoil(on: root)
        addGimCloth(on: root)
        addGimBase(on: root)
        addGimShadow(on: root)
        polishSoftLeveeMossCrestMaterials(on: root)
    }

    private static func addGimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeveeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGimStems(on root: SCNNode) {
        if root.childNode(withName: "htGimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeveeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeveeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGimBees(on root: SCNNode) {
        if root.childNode(withName: "htGimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeveeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGimDew(on root: SCNNode) {
        if root.childNode(withName: "htGimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeveeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGimGrass(on root: SCNNode) {
        if root.childNode(withName: "htGimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeveeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeveeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGimStone(on root: SCNNode) {
        if root.childNode(withName: "htGimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeveeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGimSoil(on root: SCNNode) {
        if root.childNode(withName: "htGimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeveeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGimCloth(on root: SCNNode) {
        if root.childNode(withName: "htGimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeveeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGimBase(on root: SCNNode) {
        if root.childNode(withName: "htGimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeveeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGimShadow(on root: SCNNode) {
        if root.childNode(withName: "htGimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGimShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLeveeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeveeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
