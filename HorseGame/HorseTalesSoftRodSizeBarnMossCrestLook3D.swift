import SceneKit
import UIKit

/// Soft HT SoftRodSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIVBlooms(on: root)
        addKIVStems(on: root)
        addKIVLeaves(on: root)
        addKIVBees(on: root)
        addKIVDew(on: root)
        addKIVGrass(on: root)
        addKIVButterfly(on: root)
        addKIVStone(on: root)
        addKIVSoil(on: root)
        addKIVCloth(on: root)
        addKIVBase(on: root)
        addKIVShadow(on: root)
        polishSoftRodSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIVStems(on root: SCNNode) {
        if root.childNode(withName: "htKIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIVBees(on root: SCNNode) {
        if root.childNode(withName: "htKIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIVDew(on root: SCNNode) {
        if root.childNode(withName: "htKIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIVStone(on root: SCNNode) {
        if root.childNode(withName: "htKIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIVBase(on root: SCNNode) {
        if root.childNode(withName: "htKIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
