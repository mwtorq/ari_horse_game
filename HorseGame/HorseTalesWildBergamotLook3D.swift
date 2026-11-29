import SceneKit
import UIKit

/// Soft HT WildBergamot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWildBergamotLook3D {

    static func applyAll(on root: SCNNode) {
        addWbgBlooms(on: root)
        addWbgStems(on: root)
        addWbgLeaves(on: root)
        addWbgBees(on: root)
        addWbgDew(on: root)
        addWbgGrass(on: root)
        addWbgButterfly(on: root)
        addWbgStone(on: root)
        addWbgSoil(on: root)
        addWbgCloth(on: root)
        addWbgBase(on: root)
        addWbgShadow(on: root)
        polishWildBergamotMaterials(on: root)
    }

    private static func addWbgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.wildBergamotBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.2, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbgStems(on root: SCNNode) {
        if root.childNode(withName: "htWbgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.wildBergamotStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.1, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.wildBergamotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.23, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbgBees(on root: SCNNode) {
        if root.childNode(withName: "htWbgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.wildBergamotBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.3, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbgDew(on root: SCNNode) {
        if root.childNode(withName: "htWbgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.wildBergamotDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.11, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbgGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.wildBergamotGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.22, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.wildBergamotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.36, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbgStone(on root: SCNNode) {
        if root.childNode(withName: "htWbgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.wildBergamotStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbgSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.wildBergamotSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWbgCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.wildBergamotCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWbgBase(on root: SCNNode) {
        if root.childNode(withName: "htWbgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.wildBergamotBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWbgShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbgShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.wildBergamotShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWildBergamotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
