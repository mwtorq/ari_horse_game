import SceneKit
import UIKit

/// Soft HT SoftRimSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHPBlooms(on: root)
        addKHPStems(on: root)
        addKHPLeaves(on: root)
        addKHPBees(on: root)
        addKHPDew(on: root)
        addKHPGrass(on: root)
        addKHPButterfly(on: root)
        addKHPStone(on: root)
        addKHPSoil(on: root)
        addKHPCloth(on: root)
        addKHPBase(on: root)
        addKHPShadow(on: root)
        polishSoftRimSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHPStems(on root: SCNNode) {
        if root.childNode(withName: "htKHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHPBees(on root: SCNNode) {
        if root.childNode(withName: "htKHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHPDew(on root: SCNNode) {
        if root.childNode(withName: "htKHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHPStone(on root: SCNNode) {
        if root.childNode(withName: "htKHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHPBase(on root: SCNNode) {
        if root.childNode(withName: "htKHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
