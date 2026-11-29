import SceneKit
import UIKit

/// Soft HT SoftBullSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCONBlooms(on: root)
        addCONStems(on: root)
        addCONLeaves(on: root)
        addCONBees(on: root)
        addCONDew(on: root)
        addCONGrass(on: root)
        addCONButterfly(on: root)
        addCONStone(on: root)
        addCONSoil(on: root)
        addCONCloth(on: root)
        addCONBase(on: root)
        addCONShadow(on: root)
        polishSoftBullSnapMossCrestMaterials(on: root)
    }

    private static func addCONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCONStems(on root: SCNNode) {
        if root.childNode(withName: "htCONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCONBees(on root: SCNNode) {
        if root.childNode(withName: "htCONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCONDew(on root: SCNNode) {
        if root.childNode(withName: "htCONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCONGrass(on root: SCNNode) {
        if root.childNode(withName: "htCONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCONStone(on root: SCNNode) {
        if root.childNode(withName: "htCONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCONSoil(on root: SCNNode) {
        if root.childNode(withName: "htCONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBullSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCONCloth(on root: SCNNode) {
        if root.childNode(withName: "htCONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBullSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCONBase(on root: SCNNode) {
        if root.childNode(withName: "htCONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBullSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCONShadow(on root: SCNNode) {
        if root.childNode(withName: "htCONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCONShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBullSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
