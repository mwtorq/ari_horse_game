import SceneKit
import UIKit

/// Soft HT SoftWaterSpigotBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterSpigotBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWPBlooms(on: root)
        addGWPStems(on: root)
        addGWPLeaves(on: root)
        addGWPBees(on: root)
        addGWPDew(on: root)
        addGWPGrass(on: root)
        addGWPButterfly(on: root)
        addGWPStone(on: root)
        addGWPSoil(on: root)
        addGWPCloth(on: root)
        addGWPBase(on: root)
        addGWPShadow(on: root)
        polishSoftWaterSpigotBarnMossCrestMaterials(on: root)
    }

    private static func addGWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterSpigotBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWPStems(on root: SCNNode) {
        if root.childNode(withName: "htGWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterSpigotBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterSpigotBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWPBees(on root: SCNNode) {
        if root.childNode(withName: "htGWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterSpigotBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWPDew(on root: SCNNode) {
        if root.childNode(withName: "htGWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterSpigotBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterSpigotBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterSpigotBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWPStone(on root: SCNNode) {
        if root.childNode(withName: "htGWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterSpigotBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterSpigotBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterSpigotBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWPBase(on root: SCNNode) {
        if root.childNode(withName: "htGWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterSpigotBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWaterSpigotBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterSpigotBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
