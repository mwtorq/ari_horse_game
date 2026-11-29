import SceneKit
import UIKit

/// Soft HT SoftTigerMothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTigerMothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKvmBlooms(on: root)
        addKvmStems(on: root)
        addKvmLeaves(on: root)
        addKvmBees(on: root)
        addKvmDew(on: root)
        addKvmGrass(on: root)
        addKvmButterfly(on: root)
        addKvmStone(on: root)
        addKvmSoil(on: root)
        addKvmCloth(on: root)
        addKvmBase(on: root)
        addKvmShadow(on: root)
        polishSoftTigerMothMossCrestMaterials(on: root)
    }

    private static func addKvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTigerMothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKvmStems(on root: SCNNode) {
        if root.childNode(withName: "htKvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTigerMothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTigerMothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKvmBees(on root: SCNNode) {
        if root.childNode(withName: "htKvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTigerMothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKvmDew(on root: SCNNode) {
        if root.childNode(withName: "htKvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTigerMothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htKvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTigerMothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTigerMothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKvmStone(on root: SCNNode) {
        if root.childNode(withName: "htKvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTigerMothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htKvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTigerMothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htKvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTigerMothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKvmBase(on root: SCNNode) {
        if root.childNode(withName: "htKvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTigerMothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htKvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKvmShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTigerMothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTigerMothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
