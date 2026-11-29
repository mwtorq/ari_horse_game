import SceneKit
import UIKit

/// Soft HT SoftBandSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMNBlooms(on: root)
        addKMNStems(on: root)
        addKMNLeaves(on: root)
        addKMNBees(on: root)
        addKMNDew(on: root)
        addKMNGrass(on: root)
        addKMNButterfly(on: root)
        addKMNStone(on: root)
        addKMNSoil(on: root)
        addKMNCloth(on: root)
        addKMNBase(on: root)
        addKMNShadow(on: root)
        polishSoftBandSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMNStems(on root: SCNNode) {
        if root.childNode(withName: "htKMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMNBees(on root: SCNNode) {
        if root.childNode(withName: "htKMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMNDew(on root: SCNNode) {
        if root.childNode(withName: "htKMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMNStone(on root: SCNNode) {
        if root.childNode(withName: "htKMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMNBase(on root: SCNNode) {
        if root.childNode(withName: "htKMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBandSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
