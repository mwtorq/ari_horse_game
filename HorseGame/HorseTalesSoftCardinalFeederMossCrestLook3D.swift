import SceneKit
import UIKit

/// Soft HT SoftCardinalFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSHBlooms(on: root)
        addDSHStems(on: root)
        addDSHLeaves(on: root)
        addDSHBees(on: root)
        addDSHDew(on: root)
        addDSHGrass(on: root)
        addDSHButterfly(on: root)
        addDSHStone(on: root)
        addDSHSoil(on: root)
        addDSHCloth(on: root)
        addDSHBase(on: root)
        addDSHShadow(on: root)
        polishSoftCardinalFeederMossCrestMaterials(on: root)
    }

    private static func addDSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSHStems(on root: SCNNode) {
        if root.childNode(withName: "htDSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSHBees(on root: SCNNode) {
        if root.childNode(withName: "htDSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSHDew(on root: SCNNode) {
        if root.childNode(withName: "htDSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSHStone(on root: SCNNode) {
        if root.childNode(withName: "htDSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCardinalFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCardinalFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSHBase(on root: SCNNode) {
        if root.childNode(withName: "htDSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCardinalFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCardinalFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
