import SceneKit
import UIKit

/// Soft HT SoftRiverRockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiverRockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHsxBlooms(on: root)
        addHsxStems(on: root)
        addHsxLeaves(on: root)
        addHsxBees(on: root)
        addHsxDew(on: root)
        addHsxGrass(on: root)
        addHsxButterfly(on: root)
        addHsxStone(on: root)
        addHsxSoil(on: root)
        addHsxCloth(on: root)
        addHsxBase(on: root)
        addHsxShadow(on: root)
        polishSoftRiverRockMossCrestMaterials(on: root)
    }

    private static func addHsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiverRockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHsxStems(on root: SCNNode) {
        if root.childNode(withName: "htHsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiverRockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiverRockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHsxBees(on root: SCNNode) {
        if root.childNode(withName: "htHsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiverRockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHsxDew(on root: SCNNode) {
        if root.childNode(withName: "htHsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiverRockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htHsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiverRockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiverRockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHsxStone(on root: SCNNode) {
        if root.childNode(withName: "htHsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiverRockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htHsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiverRockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htHsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiverRockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHsxBase(on root: SCNNode) {
        if root.childNode(withName: "htHsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiverRockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htHsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsxShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiverRockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiverRockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
