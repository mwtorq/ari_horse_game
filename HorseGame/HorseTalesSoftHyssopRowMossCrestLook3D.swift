import SceneKit
import UIKit

/// Soft HT SoftHyssopRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyssopRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHBBlooms(on: root)
        addAHBStems(on: root)
        addAHBLeaves(on: root)
        addAHBBees(on: root)
        addAHBDew(on: root)
        addAHBGrass(on: root)
        addAHBButterfly(on: root)
        addAHBStone(on: root)
        addAHBSoil(on: root)
        addAHBCloth(on: root)
        addAHBBase(on: root)
        addAHBShadow(on: root)
        polishSoftHyssopRowMossCrestMaterials(on: root)
    }

    private static func addAHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyssopRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHBStems(on root: SCNNode) {
        if root.childNode(withName: "htAHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyssopRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyssopRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHBBees(on root: SCNNode) {
        if root.childNode(withName: "htAHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyssopRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHBDew(on root: SCNNode) {
        if root.childNode(withName: "htAHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyssopRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyssopRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyssopRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHBStone(on root: SCNNode) {
        if root.childNode(withName: "htAHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyssopRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHyssopRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHyssopRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHBBase(on root: SCNNode) {
        if root.childNode(withName: "htAHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHyssopRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHyssopRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyssopRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
