import SceneKit
import UIKit

/// Soft HT SoftLaserTherapyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaserTherapyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIBBlooms(on: root)
        addGIBStems(on: root)
        addGIBLeaves(on: root)
        addGIBBees(on: root)
        addGIBDew(on: root)
        addGIBGrass(on: root)
        addGIBButterfly(on: root)
        addGIBStone(on: root)
        addGIBSoil(on: root)
        addGIBCloth(on: root)
        addGIBBase(on: root)
        addGIBShadow(on: root)
        polishSoftLaserTherapyBarnMossCrestMaterials(on: root)
    }

    private static func addGIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaserTherapyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIBStems(on root: SCNNode) {
        if root.childNode(withName: "htGIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaserTherapyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaserTherapyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIBBees(on root: SCNNode) {
        if root.childNode(withName: "htGIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaserTherapyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIBDew(on root: SCNNode) {
        if root.childNode(withName: "htGIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaserTherapyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaserTherapyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaserTherapyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIBStone(on root: SCNNode) {
        if root.childNode(withName: "htGIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaserTherapyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaserTherapyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaserTherapyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIBBase(on root: SCNNode) {
        if root.childNode(withName: "htGIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaserTherapyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaserTherapyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaserTherapyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
