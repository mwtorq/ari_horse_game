import SceneKit
import UIKit

/// Soft HT SoftAnvilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnvilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCibBlooms(on: root)
        addCibStems(on: root)
        addCibLeaves(on: root)
        addCibBees(on: root)
        addCibDew(on: root)
        addCibGrass(on: root)
        addCibButterfly(on: root)
        addCibStone(on: root)
        addCibSoil(on: root)
        addCibCloth(on: root)
        addCibBase(on: root)
        addCibShadow(on: root)
        polishSoftAnvilMossCrestMaterials(on: root)
    }

    private static func addCibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnvilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCibStems(on root: SCNNode) {
        if root.childNode(withName: "htCibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnvilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnvilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCibBees(on root: SCNNode) {
        if root.childNode(withName: "htCibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnvilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCibDew(on root: SCNNode) {
        if root.childNode(withName: "htCibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnvilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCibGrass(on root: SCNNode) {
        if root.childNode(withName: "htCibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnvilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnvilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCibStone(on root: SCNNode) {
        if root.childNode(withName: "htCibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnvilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCibSoil(on root: SCNNode) {
        if root.childNode(withName: "htCibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnvilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCibCloth(on root: SCNNode) {
        if root.childNode(withName: "htCibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnvilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCibBase(on root: SCNNode) {
        if root.childNode(withName: "htCibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnvilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCibShadow(on root: SCNNode) {
        if root.childNode(withName: "htCibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCibShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnvilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnvilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
