import SceneKit
import UIKit

/// Soft HT SoftKiwiRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKiwiRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMBBlooms(on: root)
        addAMBStems(on: root)
        addAMBLeaves(on: root)
        addAMBBees(on: root)
        addAMBDew(on: root)
        addAMBGrass(on: root)
        addAMBButterfly(on: root)
        addAMBStone(on: root)
        addAMBSoil(on: root)
        addAMBCloth(on: root)
        addAMBBase(on: root)
        addAMBShadow(on: root)
        polishSoftKiwiRowMossCrestMaterials(on: root)
    }

    private static func addAMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKiwiRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMBStems(on root: SCNNode) {
        if root.childNode(withName: "htAMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKiwiRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKiwiRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMBBees(on root: SCNNode) {
        if root.childNode(withName: "htAMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKiwiRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMBDew(on root: SCNNode) {
        if root.childNode(withName: "htAMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKiwiRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKiwiRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKiwiRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMBStone(on root: SCNNode) {
        if root.childNode(withName: "htAMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKiwiRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiwiRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiwiRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMBBase(on root: SCNNode) {
        if root.childNode(withName: "htAMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiwiRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKiwiRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKiwiRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
