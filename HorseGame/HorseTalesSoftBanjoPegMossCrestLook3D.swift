import SceneKit
import UIKit

/// Soft HT SoftBanjoPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBanjoPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGkuBlooms(on: root)
        addGkuStems(on: root)
        addGkuLeaves(on: root)
        addGkuBees(on: root)
        addGkuDew(on: root)
        addGkuGrass(on: root)
        addGkuButterfly(on: root)
        addGkuStone(on: root)
        addGkuSoil(on: root)
        addGkuCloth(on: root)
        addGkuBase(on: root)
        addGkuShadow(on: root)
        polishSoftBanjoPegMossCrestMaterials(on: root)
    }

    private static func addGkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBanjoPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGkuStems(on root: SCNNode) {
        if root.childNode(withName: "htGkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBanjoPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBanjoPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGkuBees(on root: SCNNode) {
        if root.childNode(withName: "htGkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBanjoPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGkuDew(on root: SCNNode) {
        if root.childNode(withName: "htGkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBanjoPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htGkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBanjoPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBanjoPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGkuStone(on root: SCNNode) {
        if root.childNode(withName: "htGkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBanjoPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htGkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBanjoPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htGkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBanjoPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGkuBase(on root: SCNNode) {
        if root.childNode(withName: "htGkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBanjoPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htGkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGkuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBanjoPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBanjoPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
