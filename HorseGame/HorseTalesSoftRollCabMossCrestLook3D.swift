import SceneKit
import UIKit

/// Soft HT SoftRollCabMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollCabMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYHBlooms(on: root)
        addCYHStems(on: root)
        addCYHLeaves(on: root)
        addCYHBees(on: root)
        addCYHDew(on: root)
        addCYHGrass(on: root)
        addCYHButterfly(on: root)
        addCYHStone(on: root)
        addCYHSoil(on: root)
        addCYHCloth(on: root)
        addCYHBase(on: root)
        addCYHShadow(on: root)
        polishSoftRollCabMossCrestMaterials(on: root)
    }

    private static func addCYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollCabMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYHStems(on root: SCNNode) {
        if root.childNode(withName: "htCYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollCabMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollCabMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYHBees(on root: SCNNode) {
        if root.childNode(withName: "htCYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollCabMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYHDew(on root: SCNNode) {
        if root.childNode(withName: "htCYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollCabMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollCabMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollCabMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYHStone(on root: SCNNode) {
        if root.childNode(withName: "htCYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollCabMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollCabMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollCabMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYHBase(on root: SCNNode) {
        if root.childNode(withName: "htCYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollCabMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollCabMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollCabMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
