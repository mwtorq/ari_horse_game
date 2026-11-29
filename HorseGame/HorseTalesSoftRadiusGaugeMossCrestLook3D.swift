import SceneKit
import UIKit

/// Soft HT SoftRadiusGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadiusGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZHBlooms(on: root)
        addCZHStems(on: root)
        addCZHLeaves(on: root)
        addCZHBees(on: root)
        addCZHDew(on: root)
        addCZHGrass(on: root)
        addCZHButterfly(on: root)
        addCZHStone(on: root)
        addCZHSoil(on: root)
        addCZHCloth(on: root)
        addCZHBase(on: root)
        addCZHShadow(on: root)
        polishSoftRadiusGaugeMossCrestMaterials(on: root)
    }

    private static func addCZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadiusGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZHStems(on root: SCNNode) {
        if root.childNode(withName: "htCZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadiusGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadiusGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZHBees(on root: SCNNode) {
        if root.childNode(withName: "htCZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadiusGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZHDew(on root: SCNNode) {
        if root.childNode(withName: "htCZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadiusGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadiusGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadiusGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZHStone(on root: SCNNode) {
        if root.childNode(withName: "htCZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadiusGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRadiusGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRadiusGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZHBase(on root: SCNNode) {
        if root.childNode(withName: "htCZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRadiusGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRadiusGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadiusGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
