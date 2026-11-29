import SceneKit
import UIKit

/// Soft HT Dropseed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDropseedLook3D {

    static func applyAll(on root: SCNNode) {
        addDpsBlooms(on: root)
        addDpsStems(on: root)
        addDpsLeaves(on: root)
        addDpsBees(on: root)
        addDpsDew(on: root)
        addDpsGrass(on: root)
        addDpsButterfly(on: root)
        addDpsStone(on: root)
        addDpsSoil(on: root)
        addDpsCloth(on: root)
        addDpsBase(on: root)
        addDpsShadow(on: root)
        polishDropseedMaterials(on: root)
    }

    private static func addDpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.dropseedBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.2, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDpsStems(on root: SCNNode) {
        if root.childNode(withName: "htDpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.dropseedStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.1, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.dropseedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.23, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDpsBees(on root: SCNNode) {
        if root.childNode(withName: "htDpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.dropseedBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.3, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDpsDew(on root: SCNNode) {
        if root.childNode(withName: "htDpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.dropseedDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.11, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htDpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.dropseedGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.22, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.dropseedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.36, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDpsStone(on root: SCNNode) {
        if root.childNode(withName: "htDpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.dropseedStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htDpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.dropseedSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htDpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.dropseedCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDpsBase(on root: SCNNode) {
        if root.childNode(withName: "htDpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.dropseedBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htDpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDpsShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.dropseedShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDropseedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
