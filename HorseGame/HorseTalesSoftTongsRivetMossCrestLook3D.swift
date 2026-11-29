import SceneKit
import UIKit

/// Soft HT SoftTongsRivetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsRivetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYNBlooms(on: root)
        addEYNStems(on: root)
        addEYNLeaves(on: root)
        addEYNBees(on: root)
        addEYNDew(on: root)
        addEYNGrass(on: root)
        addEYNButterfly(on: root)
        addEYNStone(on: root)
        addEYNSoil(on: root)
        addEYNCloth(on: root)
        addEYNBase(on: root)
        addEYNShadow(on: root)
        polishSoftTongsRivetMossCrestMaterials(on: root)
    }

    private static func addEYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsRivetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYNStems(on root: SCNNode) {
        if root.childNode(withName: "htEYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsRivetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsRivetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYNBees(on root: SCNNode) {
        if root.childNode(withName: "htEYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsRivetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYNDew(on root: SCNNode) {
        if root.childNode(withName: "htEYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsRivetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsRivetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsRivetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYNStone(on root: SCNNode) {
        if root.childNode(withName: "htEYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsRivetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTongsRivetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTongsRivetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYNBase(on root: SCNNode) {
        if root.childNode(withName: "htEYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTongsRivetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTongsRivetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsRivetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
