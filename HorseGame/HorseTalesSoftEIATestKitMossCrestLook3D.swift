import SceneKit
import UIKit

/// Soft HT SoftEIATestKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEIATestKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLBBlooms(on: root)
        addCLBStems(on: root)
        addCLBLeaves(on: root)
        addCLBBees(on: root)
        addCLBDew(on: root)
        addCLBGrass(on: root)
        addCLBButterfly(on: root)
        addCLBStone(on: root)
        addCLBSoil(on: root)
        addCLBCloth(on: root)
        addCLBBase(on: root)
        addCLBShadow(on: root)
        polishSoftEIATestKitMossCrestMaterials(on: root)
    }

    private static func addCLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEIATestKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLBStems(on root: SCNNode) {
        if root.childNode(withName: "htCLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEIATestKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEIATestKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLBBees(on root: SCNNode) {
        if root.childNode(withName: "htCLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEIATestKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLBDew(on root: SCNNode) {
        if root.childNode(withName: "htCLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEIATestKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEIATestKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEIATestKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLBStone(on root: SCNNode) {
        if root.childNode(withName: "htCLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEIATestKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEIATestKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEIATestKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLBBase(on root: SCNNode) {
        if root.childNode(withName: "htCLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEIATestKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEIATestKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEIATestKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
