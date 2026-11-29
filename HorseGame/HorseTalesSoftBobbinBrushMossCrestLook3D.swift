import SceneKit
import UIKit

/// Soft HT SoftBobbinBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDSBlooms(on: root)
        addKDSStems(on: root)
        addKDSLeaves(on: root)
        addKDSBees(on: root)
        addKDSDew(on: root)
        addKDSGrass(on: root)
        addKDSButterfly(on: root)
        addKDSStone(on: root)
        addKDSSoil(on: root)
        addKDSCloth(on: root)
        addKDSBase(on: root)
        addKDSShadow(on: root)
        polishSoftBobbinBrushMossCrestMaterials(on: root)
    }

    private static func addKDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDSStems(on root: SCNNode) {
        if root.childNode(withName: "htKDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDSBees(on root: SCNNode) {
        if root.childNode(withName: "htKDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDSDew(on root: SCNNode) {
        if root.childNode(withName: "htKDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDSStone(on root: SCNNode) {
        if root.childNode(withName: "htKDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDSBase(on root: SCNNode) {
        if root.childNode(withName: "htKDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBobbinBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
