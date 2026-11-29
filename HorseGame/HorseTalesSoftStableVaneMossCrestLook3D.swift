import SceneKit
import UIKit

/// Soft HT SoftStableVaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableVaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQLBlooms(on: root)
        addGQLStems(on: root)
        addGQLLeaves(on: root)
        addGQLBees(on: root)
        addGQLDew(on: root)
        addGQLGrass(on: root)
        addGQLButterfly(on: root)
        addGQLStone(on: root)
        addGQLSoil(on: root)
        addGQLCloth(on: root)
        addGQLBase(on: root)
        addGQLShadow(on: root)
        polishSoftStableVaneMossCrestMaterials(on: root)
    }

    private static func addGQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableVaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQLStems(on root: SCNNode) {
        if root.childNode(withName: "htGQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableVaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableVaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQLBees(on root: SCNNode) {
        if root.childNode(withName: "htGQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableVaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQLDew(on root: SCNNode) {
        if root.childNode(withName: "htGQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableVaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableVaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableVaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQLStone(on root: SCNNode) {
        if root.childNode(withName: "htGQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableVaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableVaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableVaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQLBase(on root: SCNNode) {
        if root.childNode(withName: "htGQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableVaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStableVaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableVaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
