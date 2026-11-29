import SceneKit
import UIKit

/// Soft HT SoftBrassShimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrassShimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGMBlooms(on: root)
        addEGMStems(on: root)
        addEGMLeaves(on: root)
        addEGMBees(on: root)
        addEGMDew(on: root)
        addEGMGrass(on: root)
        addEGMButterfly(on: root)
        addEGMStone(on: root)
        addEGMSoil(on: root)
        addEGMCloth(on: root)
        addEGMBase(on: root)
        addEGMShadow(on: root)
        polishSoftBrassShimMossCrestMaterials(on: root)
    }

    private static func addEGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrassShimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGMStems(on root: SCNNode) {
        if root.childNode(withName: "htEGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrassShimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrassShimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGMBees(on root: SCNNode) {
        if root.childNode(withName: "htEGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrassShimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGMDew(on root: SCNNode) {
        if root.childNode(withName: "htEGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrassShimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrassShimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrassShimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGMStone(on root: SCNNode) {
        if root.childNode(withName: "htEGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrassShimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrassShimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrassShimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGMBase(on root: SCNNode) {
        if root.childNode(withName: "htEGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrassShimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrassShimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrassShimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
