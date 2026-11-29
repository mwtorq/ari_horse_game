import SceneKit
import UIKit

/// Soft HT SoftBanjoFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBanjoFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSHBlooms(on: root)
        addCSHStems(on: root)
        addCSHLeaves(on: root)
        addCSHBees(on: root)
        addCSHDew(on: root)
        addCSHGrass(on: root)
        addCSHButterfly(on: root)
        addCSHStone(on: root)
        addCSHSoil(on: root)
        addCSHCloth(on: root)
        addCSHBase(on: root)
        addCSHShadow(on: root)
        polishSoftBanjoFittingMossCrestMaterials(on: root)
    }

    private static func addCSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBanjoFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSHStems(on root: SCNNode) {
        if root.childNode(withName: "htCSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBanjoFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBanjoFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSHBees(on root: SCNNode) {
        if root.childNode(withName: "htCSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBanjoFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSHDew(on root: SCNNode) {
        if root.childNode(withName: "htCSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBanjoFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBanjoFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBanjoFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSHStone(on root: SCNNode) {
        if root.childNode(withName: "htCSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBanjoFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBanjoFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBanjoFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSHBase(on root: SCNNode) {
        if root.childNode(withName: "htCSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBanjoFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBanjoFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBanjoFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
