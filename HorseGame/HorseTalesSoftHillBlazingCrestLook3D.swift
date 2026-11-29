import SceneKit
import UIKit

/// Soft HT SoftHillBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHillBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbmBlooms(on: root)
        addHbmStems(on: root)
        addHbmLeaves(on: root)
        addHbmBees(on: root)
        addHbmDew(on: root)
        addHbmGrass(on: root)
        addHbmButterfly(on: root)
        addHbmStone(on: root)
        addHbmSoil(on: root)
        addHbmCloth(on: root)
        addHbmBase(on: root)
        addHbmShadow(on: root)
        polishSoftHillBlazingCrestMaterials(on: root)
    }

    private static func addHbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHillBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbmStems(on root: SCNNode) {
        if root.childNode(withName: "htHbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHillBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHillBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbmBees(on root: SCNNode) {
        if root.childNode(withName: "htHbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHillBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbmDew(on root: SCNNode) {
        if root.childNode(withName: "htHbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHillBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHillBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHillBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbmStone(on root: SCNNode) {
        if root.childNode(withName: "htHbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHillBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbmBase(on root: SCNNode) {
        if root.childNode(withName: "htHbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHillBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHillBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
