import SceneKit
import UIKit

/// Soft HT SoftGageBlockSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGageBlockSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGCBlooms(on: root)
        addEGCStems(on: root)
        addEGCLeaves(on: root)
        addEGCBees(on: root)
        addEGCDew(on: root)
        addEGCGrass(on: root)
        addEGCButterfly(on: root)
        addEGCStone(on: root)
        addEGCSoil(on: root)
        addEGCCloth(on: root)
        addEGCBase(on: root)
        addEGCShadow(on: root)
        polishSoftGageBlockSetMossCrestMaterials(on: root)
    }

    private static func addEGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGageBlockSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGCStems(on root: SCNNode) {
        if root.childNode(withName: "htEGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGageBlockSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGageBlockSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGCBees(on root: SCNNode) {
        if root.childNode(withName: "htEGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGageBlockSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGCDew(on root: SCNNode) {
        if root.childNode(withName: "htEGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGageBlockSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGageBlockSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGageBlockSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGCStone(on root: SCNNode) {
        if root.childNode(withName: "htEGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGageBlockSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGageBlockSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGageBlockSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGCBase(on root: SCNNode) {
        if root.childNode(withName: "htEGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGageBlockSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGageBlockSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGageBlockSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
