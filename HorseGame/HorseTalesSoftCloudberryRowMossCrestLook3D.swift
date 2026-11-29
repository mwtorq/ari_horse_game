import SceneKit
import UIKit

/// Soft HT SoftCloudberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloudberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALBBlooms(on: root)
        addALBStems(on: root)
        addALBLeaves(on: root)
        addALBBees(on: root)
        addALBDew(on: root)
        addALBGrass(on: root)
        addALBButterfly(on: root)
        addALBStone(on: root)
        addALBSoil(on: root)
        addALBCloth(on: root)
        addALBBase(on: root)
        addALBShadow(on: root)
        polishSoftCloudberryRowMossCrestMaterials(on: root)
    }

    private static func addALBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloudberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALBStems(on root: SCNNode) {
        if root.childNode(withName: "htALBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloudberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloudberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALBBees(on root: SCNNode) {
        if root.childNode(withName: "htALBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloudberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALBDew(on root: SCNNode) {
        if root.childNode(withName: "htALBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloudberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALBGrass(on root: SCNNode) {
        if root.childNode(withName: "htALBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloudberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloudberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALBStone(on root: SCNNode) {
        if root.childNode(withName: "htALBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloudberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALBSoil(on root: SCNNode) {
        if root.childNode(withName: "htALBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALBCloth(on root: SCNNode) {
        if root.childNode(withName: "htALBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALBBase(on root: SCNNode) {
        if root.childNode(withName: "htALBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALBShadow(on root: SCNNode) {
        if root.childNode(withName: "htALBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCloudberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloudberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
