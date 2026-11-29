import SceneKit
import UIKit

/// Soft HT SoftRetarderPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRetarderPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQHBlooms(on: root)
        addEQHStems(on: root)
        addEQHLeaves(on: root)
        addEQHBees(on: root)
        addEQHDew(on: root)
        addEQHGrass(on: root)
        addEQHButterfly(on: root)
        addEQHStone(on: root)
        addEQHSoil(on: root)
        addEQHCloth(on: root)
        addEQHBase(on: root)
        addEQHShadow(on: root)
        polishSoftRetarderPaintMossCrestMaterials(on: root)
    }

    private static func addEQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRetarderPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQHStems(on root: SCNNode) {
        if root.childNode(withName: "htEQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRetarderPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRetarderPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQHBees(on root: SCNNode) {
        if root.childNode(withName: "htEQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRetarderPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQHDew(on root: SCNNode) {
        if root.childNode(withName: "htEQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRetarderPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRetarderPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRetarderPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQHStone(on root: SCNNode) {
        if root.childNode(withName: "htEQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRetarderPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRetarderPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRetarderPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQHBase(on root: SCNNode) {
        if root.childNode(withName: "htEQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRetarderPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRetarderPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRetarderPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
