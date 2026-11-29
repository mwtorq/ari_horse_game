import SceneKit
import UIKit

/// Soft HT SoftLipBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLBBlooms(on: root)
        addKLBStems(on: root)
        addKLBLeaves(on: root)
        addKLBBees(on: root)
        addKLBDew(on: root)
        addKLBGrass(on: root)
        addKLBButterfly(on: root)
        addKLBStone(on: root)
        addKLBSoil(on: root)
        addKLBCloth(on: root)
        addKLBBase(on: root)
        addKLBShadow(on: root)
        polishSoftLipBagBarnMossCrestMaterials(on: root)
    }

    private static func addKLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLBStems(on root: SCNNode) {
        if root.childNode(withName: "htKLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLBBees(on root: SCNNode) {
        if root.childNode(withName: "htKLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLBDew(on root: SCNNode) {
        if root.childNode(withName: "htKLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLBStone(on root: SCNNode) {
        if root.childNode(withName: "htKLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLBBase(on root: SCNNode) {
        if root.childNode(withName: "htKLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLipBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
