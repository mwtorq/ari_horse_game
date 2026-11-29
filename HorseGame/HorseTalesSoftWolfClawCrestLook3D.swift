import SceneKit
import UIKit

/// Soft HT SoftWolfClawCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWolfClawCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOanBlooms(on: root)
        addOanStems(on: root)
        addOanLeaves(on: root)
        addOanBees(on: root)
        addOanDew(on: root)
        addOanGrass(on: root)
        addOanButterfly(on: root)
        addOanStone(on: root)
        addOanSoil(on: root)
        addOanCloth(on: root)
        addOanBase(on: root)
        addOanShadow(on: root)
        polishSoftWolfClawCrestMaterials(on: root)
    }

    private static func addOanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWolfClawCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOanStems(on root: SCNNode) {
        if root.childNode(withName: "htOanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWolfClawCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWolfClawCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOanBees(on root: SCNNode) {
        if root.childNode(withName: "htOanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWolfClawCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOanDew(on root: SCNNode) {
        if root.childNode(withName: "htOanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWolfClawCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOanGrass(on root: SCNNode) {
        if root.childNode(withName: "htOanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWolfClawCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWolfClawCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOanStone(on root: SCNNode) {
        if root.childNode(withName: "htOanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWolfClawCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOanSoil(on root: SCNNode) {
        if root.childNode(withName: "htOanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfClawCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOanCloth(on root: SCNNode) {
        if root.childNode(withName: "htOanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfClawCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOanBase(on root: SCNNode) {
        if root.childNode(withName: "htOanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfClawCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOanShadow(on root: SCNNode) {
        if root.childNode(withName: "htOanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOanShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWolfClawCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWolfClawCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
