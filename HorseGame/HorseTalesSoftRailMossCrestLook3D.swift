import SceneKit
import UIKit

/// Soft HT SoftRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbxBlooms(on: root)
        addCbxStems(on: root)
        addCbxLeaves(on: root)
        addCbxBees(on: root)
        addCbxDew(on: root)
        addCbxGrass(on: root)
        addCbxButterfly(on: root)
        addCbxStone(on: root)
        addCbxSoil(on: root)
        addCbxCloth(on: root)
        addCbxBase(on: root)
        addCbxShadow(on: root)
        polishSoftRailMossCrestMaterials(on: root)
    }

    private static func addCbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbxStems(on root: SCNNode) {
        if root.childNode(withName: "htCbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbxBees(on root: SCNNode) {
        if root.childNode(withName: "htCbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbxDew(on root: SCNNode) {
        if root.childNode(withName: "htCbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbxStone(on root: SCNNode) {
        if root.childNode(withName: "htCbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbxBase(on root: SCNNode) {
        if root.childNode(withName: "htCbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
