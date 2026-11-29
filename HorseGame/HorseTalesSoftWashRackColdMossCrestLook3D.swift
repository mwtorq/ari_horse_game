import SceneKit
import UIKit

/// Soft HT SoftWashRackColdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackColdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGHBlooms(on: root)
        addHGHStems(on: root)
        addHGHLeaves(on: root)
        addHGHBees(on: root)
        addHGHDew(on: root)
        addHGHGrass(on: root)
        addHGHButterfly(on: root)
        addHGHStone(on: root)
        addHGHSoil(on: root)
        addHGHCloth(on: root)
        addHGHBase(on: root)
        addHGHShadow(on: root)
        polishSoftWashRackColdMossCrestMaterials(on: root)
    }

    private static func addHGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackColdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGHStems(on root: SCNNode) {
        if root.childNode(withName: "htHGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackColdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackColdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGHBees(on root: SCNNode) {
        if root.childNode(withName: "htHGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackColdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGHDew(on root: SCNNode) {
        if root.childNode(withName: "htHGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackColdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackColdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackColdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGHStone(on root: SCNNode) {
        if root.childNode(withName: "htHGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackColdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackColdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackColdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGHBase(on root: SCNNode) {
        if root.childNode(withName: "htHGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackColdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackColdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackColdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
