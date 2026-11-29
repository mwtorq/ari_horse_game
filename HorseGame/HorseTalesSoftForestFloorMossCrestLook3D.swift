import SceneKit
import UIKit

/// Soft HT SoftForestFloorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForestFloorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFfmBlooms(on: root)
        addFfmStems(on: root)
        addFfmLeaves(on: root)
        addFfmBees(on: root)
        addFfmDew(on: root)
        addFfmGrass(on: root)
        addFfmButterfly(on: root)
        addFfmStone(on: root)
        addFfmSoil(on: root)
        addFfmCloth(on: root)
        addFfmBase(on: root)
        addFfmShadow(on: root)
        polishSoftForestFloorMossCrestMaterials(on: root)
    }

    private static func addFfmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFfmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softForestFloorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfmStems(on root: SCNNode) {
        if root.childNode(withName: "htFfmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softForestFloorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFfmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFfmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softForestFloorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFfmBees(on root: SCNNode) {
        if root.childNode(withName: "htFfmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softForestFloorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfmDew(on root: SCNNode) {
        if root.childNode(withName: "htFfmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softForestFloorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFfmGrass(on root: SCNNode) {
        if root.childNode(withName: "htFfmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softForestFloorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFfmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFfmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softForestFloorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFfmStone(on root: SCNNode) {
        if root.childNode(withName: "htFfmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softForestFloorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFfmSoil(on root: SCNNode) {
        if root.childNode(withName: "htFfmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForestFloorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFfmCloth(on root: SCNNode) {
        if root.childNode(withName: "htFfmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForestFloorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFfmBase(on root: SCNNode) {
        if root.childNode(withName: "htFfmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForestFloorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFfmShadow(on root: SCNNode) {
        if root.childNode(withName: "htFfmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFfmShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softForestFloorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForestFloorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
