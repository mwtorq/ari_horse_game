import SceneKit
import UIKit

/// Soft HT SoftPastureMineralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureMineralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZRBlooms(on: root)
        addGZRStems(on: root)
        addGZRLeaves(on: root)
        addGZRBees(on: root)
        addGZRDew(on: root)
        addGZRGrass(on: root)
        addGZRButterfly(on: root)
        addGZRStone(on: root)
        addGZRSoil(on: root)
        addGZRCloth(on: root)
        addGZRBase(on: root)
        addGZRShadow(on: root)
        polishSoftPastureMineralMossCrestMaterials(on: root)
    }

    private static func addGZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureMineralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZRStems(on root: SCNNode) {
        if root.childNode(withName: "htGZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureMineralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureMineralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZRBees(on root: SCNNode) {
        if root.childNode(withName: "htGZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureMineralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZRDew(on root: SCNNode) {
        if root.childNode(withName: "htGZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureMineralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureMineralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureMineralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZRStone(on root: SCNNode) {
        if root.childNode(withName: "htGZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureMineralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureMineralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureMineralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZRBase(on root: SCNNode) {
        if root.childNode(withName: "htGZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureMineralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureMineralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureMineralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
