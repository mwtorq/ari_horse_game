import SceneKit
import UIKit

/// Soft HT SoftPlasmaCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlasmaCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJHBlooms(on: root)
        addEJHStems(on: root)
        addEJHLeaves(on: root)
        addEJHBees(on: root)
        addEJHDew(on: root)
        addEJHGrass(on: root)
        addEJHButterfly(on: root)
        addEJHStone(on: root)
        addEJHSoil(on: root)
        addEJHCloth(on: root)
        addEJHBase(on: root)
        addEJHShadow(on: root)
        polishSoftPlasmaCutterMossCrestMaterials(on: root)
    }

    private static func addEJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlasmaCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJHStems(on root: SCNNode) {
        if root.childNode(withName: "htEJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlasmaCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlasmaCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJHBees(on root: SCNNode) {
        if root.childNode(withName: "htEJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlasmaCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJHDew(on root: SCNNode) {
        if root.childNode(withName: "htEJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlasmaCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlasmaCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlasmaCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJHStone(on root: SCNNode) {
        if root.childNode(withName: "htEJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlasmaCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlasmaCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlasmaCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJHBase(on root: SCNNode) {
        if root.childNode(withName: "htEJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlasmaCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlasmaCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlasmaCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
