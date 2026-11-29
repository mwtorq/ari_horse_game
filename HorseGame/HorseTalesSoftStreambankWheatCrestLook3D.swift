import SceneKit
import UIKit

/// Soft HT SoftStreambankWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStreambankWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbvBlooms(on: root)
        addSbvStems(on: root)
        addSbvLeaves(on: root)
        addSbvBees(on: root)
        addSbvDew(on: root)
        addSbvGrass(on: root)
        addSbvButterfly(on: root)
        addSbvStone(on: root)
        addSbvSoil(on: root)
        addSbvCloth(on: root)
        addSbvBase(on: root)
        addSbvShadow(on: root)
        polishSoftStreambankWheatCrestMaterials(on: root)
    }

    private static func addSbvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStreambankWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbvStems(on root: SCNNode) {
        if root.childNode(withName: "htSbvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStreambankWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStreambankWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbvBees(on root: SCNNode) {
        if root.childNode(withName: "htSbvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStreambankWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbvDew(on root: SCNNode) {
        if root.childNode(withName: "htSbvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStreambankWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStreambankWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStreambankWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbvStone(on root: SCNNode) {
        if root.childNode(withName: "htSbvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStreambankWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreambankWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreambankWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbvBase(on root: SCNNode) {
        if root.childNode(withName: "htSbvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreambankWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbvShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStreambankWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStreambankWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
