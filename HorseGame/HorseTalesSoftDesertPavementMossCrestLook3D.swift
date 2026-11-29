import SceneKit
import UIKit

/// Soft HT SoftDesertPavementMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDesertPavementMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMieBlooms(on: root)
        addMieStems(on: root)
        addMieLeaves(on: root)
        addMieBees(on: root)
        addMieDew(on: root)
        addMieGrass(on: root)
        addMieButterfly(on: root)
        addMieStone(on: root)
        addMieSoil(on: root)
        addMieCloth(on: root)
        addMieBase(on: root)
        addMieShadow(on: root)
        polishSoftDesertPavementMossCrestMaterials(on: root)
    }

    private static func addMieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDesertPavementMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMieStems(on root: SCNNode) {
        if root.childNode(withName: "htMieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDesertPavementMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDesertPavementMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMieBees(on root: SCNNode) {
        if root.childNode(withName: "htMieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDesertPavementMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMieDew(on root: SCNNode) {
        if root.childNode(withName: "htMieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDesertPavementMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMieGrass(on root: SCNNode) {
        if root.childNode(withName: "htMieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDesertPavementMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDesertPavementMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMieStone(on root: SCNNode) {
        if root.childNode(withName: "htMieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDesertPavementMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMieSoil(on root: SCNNode) {
        if root.childNode(withName: "htMieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertPavementMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMieCloth(on root: SCNNode) {
        if root.childNode(withName: "htMieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertPavementMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMieBase(on root: SCNNode) {
        if root.childNode(withName: "htMieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertPavementMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMieShadow(on root: SCNNode) {
        if root.childNode(withName: "htMieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMieShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDesertPavementMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDesertPavementMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
