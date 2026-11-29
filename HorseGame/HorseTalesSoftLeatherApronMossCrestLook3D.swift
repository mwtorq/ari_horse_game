import SceneKit
import UIKit

/// Soft HT SoftLeatherApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKibBlooms(on: root)
        addKibStems(on: root)
        addKibLeaves(on: root)
        addKibBees(on: root)
        addKibDew(on: root)
        addKibGrass(on: root)
        addKibButterfly(on: root)
        addKibStone(on: root)
        addKibSoil(on: root)
        addKibCloth(on: root)
        addKibBase(on: root)
        addKibShadow(on: root)
        polishSoftLeatherApronMossCrestMaterials(on: root)
    }

    private static func addKibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKibStems(on root: SCNNode) {
        if root.childNode(withName: "htKibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKibBees(on root: SCNNode) {
        if root.childNode(withName: "htKibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKibDew(on root: SCNNode) {
        if root.childNode(withName: "htKibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKibGrass(on root: SCNNode) {
        if root.childNode(withName: "htKibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKibStone(on root: SCNNode) {
        if root.childNode(withName: "htKibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKibSoil(on root: SCNNode) {
        if root.childNode(withName: "htKibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKibCloth(on root: SCNNode) {
        if root.childNode(withName: "htKibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKibBase(on root: SCNNode) {
        if root.childNode(withName: "htKibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKibShadow(on root: SCNNode) {
        if root.childNode(withName: "htKibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKibShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
