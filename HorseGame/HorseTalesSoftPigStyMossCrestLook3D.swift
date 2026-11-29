import SceneKit
import UIKit

/// Soft HT SoftPigStyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigStyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASHBlooms(on: root)
        addASHStems(on: root)
        addASHLeaves(on: root)
        addASHBees(on: root)
        addASHDew(on: root)
        addASHGrass(on: root)
        addASHButterfly(on: root)
        addASHStone(on: root)
        addASHSoil(on: root)
        addASHCloth(on: root)
        addASHBase(on: root)
        addASHShadow(on: root)
        polishSoftPigStyMossCrestMaterials(on: root)
    }

    private static func addASHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigStyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASHStems(on root: SCNNode) {
        if root.childNode(withName: "htASHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigStyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigStyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASHBees(on root: SCNNode) {
        if root.childNode(withName: "htASHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigStyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASHDew(on root: SCNNode) {
        if root.childNode(withName: "htASHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigStyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASHGrass(on root: SCNNode) {
        if root.childNode(withName: "htASHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigStyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigStyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASHStone(on root: SCNNode) {
        if root.childNode(withName: "htASHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigStyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASHSoil(on root: SCNNode) {
        if root.childNode(withName: "htASHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPigStyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASHCloth(on root: SCNNode) {
        if root.childNode(withName: "htASHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPigStyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASHBase(on root: SCNNode) {
        if root.childNode(withName: "htASHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPigStyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASHShadow(on root: SCNNode) {
        if root.childNode(withName: "htASHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPigStyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigStyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
