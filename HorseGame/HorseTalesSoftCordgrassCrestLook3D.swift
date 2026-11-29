import SceneKit
import UIKit

/// Soft HT SoftCordgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCordgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCdgBlooms(on: root)
        addCdgStems(on: root)
        addCdgLeaves(on: root)
        addCdgBees(on: root)
        addCdgDew(on: root)
        addCdgGrass(on: root)
        addCdgButterfly(on: root)
        addCdgStone(on: root)
        addCdgSoil(on: root)
        addCdgCloth(on: root)
        addCdgBase(on: root)
        addCdgShadow(on: root)
        polishSoftCordgrassCrestMaterials(on: root)
    }

    private static func addCdgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCdgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCordgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdgStems(on root: SCNNode) {
        if root.childNode(withName: "htCdgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCordgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCdgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCordgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCdgBees(on root: SCNNode) {
        if root.childNode(withName: "htCdgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCordgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdgDew(on root: SCNNode) {
        if root.childNode(withName: "htCdgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCordgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCdgGrass(on root: SCNNode) {
        if root.childNode(withName: "htCdgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCordgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCdgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCdgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCordgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdgStone(on root: SCNNode) {
        if root.childNode(withName: "htCdgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCordgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdgSoil(on root: SCNNode) {
        if root.childNode(withName: "htCdgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCordgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdgCloth(on root: SCNNode) {
        if root.childNode(withName: "htCdgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCordgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdgBase(on root: SCNNode) {
        if root.childNode(withName: "htCdgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCordgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdgShadow(on root: SCNNode) {
        if root.childNode(withName: "htCdgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdgShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCordgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCordgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
