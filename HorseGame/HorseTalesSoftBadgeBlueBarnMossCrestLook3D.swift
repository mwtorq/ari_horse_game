import SceneKit
import UIKit

/// Soft HT SoftBadgeBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMHBlooms(on: root)
        addJMHStems(on: root)
        addJMHLeaves(on: root)
        addJMHBees(on: root)
        addJMHDew(on: root)
        addJMHGrass(on: root)
        addJMHButterfly(on: root)
        addJMHStone(on: root)
        addJMHSoil(on: root)
        addJMHCloth(on: root)
        addJMHBase(on: root)
        addJMHShadow(on: root)
        polishSoftBadgeBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMHStems(on root: SCNNode) {
        if root.childNode(withName: "htJMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMHBees(on root: SCNNode) {
        if root.childNode(withName: "htJMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMHDew(on root: SCNNode) {
        if root.childNode(withName: "htJMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMHStone(on root: SCNNode) {
        if root.childNode(withName: "htJMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgeBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgeBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMHBase(on root: SCNNode) {
        if root.childNode(withName: "htJMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgeBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgeBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
