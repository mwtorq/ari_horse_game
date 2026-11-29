import SceneKit
import UIKit

/// Soft HT SoftFencePolyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFencePolyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVUBlooms(on: root)
        addGVUStems(on: root)
        addGVULeaves(on: root)
        addGVUBees(on: root)
        addGVUDew(on: root)
        addGVUGrass(on: root)
        addGVUButterfly(on: root)
        addGVUStone(on: root)
        addGVUSoil(on: root)
        addGVUCloth(on: root)
        addGVUBase(on: root)
        addGVUShadow(on: root)
        polishSoftFencePolyBarnMossCrestMaterials(on: root)
    }

    private static func addGVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFencePolyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVUStems(on root: SCNNode) {
        if root.childNode(withName: "htGVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFencePolyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFencePolyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVUBees(on root: SCNNode) {
        if root.childNode(withName: "htGVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFencePolyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVUDew(on root: SCNNode) {
        if root.childNode(withName: "htGVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFencePolyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFencePolyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFencePolyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVUStone(on root: SCNNode) {
        if root.childNode(withName: "htGVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFencePolyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePolyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePolyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVUBase(on root: SCNNode) {
        if root.childNode(withName: "htGVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePolyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePolyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFencePolyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
