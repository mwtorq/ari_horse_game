import SceneKit
import UIKit

/// Soft HT SoftStableMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRBBlooms(on: root)
        addGRBStems(on: root)
        addGRBLeaves(on: root)
        addGRBBees(on: root)
        addGRBDew(on: root)
        addGRBGrass(on: root)
        addGRBButterfly(on: root)
        addGRBStone(on: root)
        addGRBSoil(on: root)
        addGRBCloth(on: root)
        addGRBBase(on: root)
        addGRBShadow(on: root)
        polishSoftStableMatMossCrestMaterials(on: root)
    }

    private static func addGRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRBStems(on root: SCNNode) {
        if root.childNode(withName: "htGRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRBBees(on root: SCNNode) {
        if root.childNode(withName: "htGRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRBDew(on root: SCNNode) {
        if root.childNode(withName: "htGRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRBStone(on root: SCNNode) {
        if root.childNode(withName: "htGRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRBBase(on root: SCNNode) {
        if root.childNode(withName: "htGRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
