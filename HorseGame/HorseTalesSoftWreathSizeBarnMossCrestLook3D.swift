import SceneKit
import UIKit

/// Soft HT SoftWreathSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFHBlooms(on: root)
        addJFHStems(on: root)
        addJFHLeaves(on: root)
        addJFHBees(on: root)
        addJFHDew(on: root)
        addJFHGrass(on: root)
        addJFHButterfly(on: root)
        addJFHStone(on: root)
        addJFHSoil(on: root)
        addJFHCloth(on: root)
        addJFHBase(on: root)
        addJFHShadow(on: root)
        polishSoftWreathSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFHStems(on root: SCNNode) {
        if root.childNode(withName: "htJFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFHBees(on root: SCNNode) {
        if root.childNode(withName: "htJFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFHDew(on root: SCNNode) {
        if root.childNode(withName: "htJFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFHStone(on root: SCNNode) {
        if root.childNode(withName: "htJFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFHBase(on root: SCNNode) {
        if root.childNode(withName: "htJFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
