import SceneKit
import UIKit

/// Soft HT SoftBobbinSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDXBlooms(on: root)
        addKDXStems(on: root)
        addKDXLeaves(on: root)
        addKDXBees(on: root)
        addKDXDew(on: root)
        addKDXGrass(on: root)
        addKDXButterfly(on: root)
        addKDXStone(on: root)
        addKDXSoil(on: root)
        addKDXCloth(on: root)
        addKDXBase(on: root)
        addKDXShadow(on: root)
        polishSoftBobbinSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDXStems(on root: SCNNode) {
        if root.childNode(withName: "htKDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDXBees(on root: SCNNode) {
        if root.childNode(withName: "htKDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDXDew(on root: SCNNode) {
        if root.childNode(withName: "htKDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDXStone(on root: SCNNode) {
        if root.childNode(withName: "htKDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDXBase(on root: SCNNode) {
        if root.childNode(withName: "htKDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
