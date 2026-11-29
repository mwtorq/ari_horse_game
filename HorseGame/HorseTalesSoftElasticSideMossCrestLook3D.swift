import SceneKit
import UIKit

/// Soft HT SoftElasticSideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElasticSideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVRBlooms(on: root)
        addBVRStems(on: root)
        addBVRLeaves(on: root)
        addBVRBees(on: root)
        addBVRDew(on: root)
        addBVRGrass(on: root)
        addBVRButterfly(on: root)
        addBVRStone(on: root)
        addBVRSoil(on: root)
        addBVRCloth(on: root)
        addBVRBase(on: root)
        addBVRShadow(on: root)
        polishSoftElasticSideMossCrestMaterials(on: root)
    }

    private static func addBVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softElasticSideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVRStems(on root: SCNNode) {
        if root.childNode(withName: "htBVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softElasticSideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softElasticSideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVRBees(on root: SCNNode) {
        if root.childNode(withName: "htBVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softElasticSideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVRDew(on root: SCNNode) {
        if root.childNode(withName: "htBVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softElasticSideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softElasticSideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softElasticSideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVRStone(on root: SCNNode) {
        if root.childNode(withName: "htBVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softElasticSideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElasticSideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElasticSideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVRBase(on root: SCNNode) {
        if root.childNode(withName: "htBVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElasticSideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElasticSideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElasticSideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
