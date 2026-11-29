import SceneKit
import UIKit

/// Soft HT SoftRodHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJBBlooms(on: root)
        addKJBStems(on: root)
        addKJBLeaves(on: root)
        addKJBBees(on: root)
        addKJBDew(on: root)
        addKJBGrass(on: root)
        addKJBButterfly(on: root)
        addKJBStone(on: root)
        addKJBSoil(on: root)
        addKJBCloth(on: root)
        addKJBBase(on: root)
        addKJBShadow(on: root)
        polishSoftRodHangerMossCrestMaterials(on: root)
    }

    private static func addKJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJBStems(on root: SCNNode) {
        if root.childNode(withName: "htKJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJBBees(on root: SCNNode) {
        if root.childNode(withName: "htKJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJBDew(on root: SCNNode) {
        if root.childNode(withName: "htKJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJBStone(on root: SCNNode) {
        if root.childNode(withName: "htKJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJBBase(on root: SCNNode) {
        if root.childNode(withName: "htKJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
