import SceneKit
import UIKit

/// Soft HT SoftMulchPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulchPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQCBlooms(on: root)
        addAQCStems(on: root)
        addAQCLeaves(on: root)
        addAQCBees(on: root)
        addAQCDew(on: root)
        addAQCGrass(on: root)
        addAQCButterfly(on: root)
        addAQCStone(on: root)
        addAQCSoil(on: root)
        addAQCCloth(on: root)
        addAQCBase(on: root)
        addAQCShadow(on: root)
        polishSoftMulchPathMossCrestMaterials(on: root)
    }

    private static func addAQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulchPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQCStems(on root: SCNNode) {
        if root.childNode(withName: "htAQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulchPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulchPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQCBees(on root: SCNNode) {
        if root.childNode(withName: "htAQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulchPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQCDew(on root: SCNNode) {
        if root.childNode(withName: "htAQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulchPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulchPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulchPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQCStone(on root: SCNNode) {
        if root.childNode(withName: "htAQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulchPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulchPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulchPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQCBase(on root: SCNNode) {
        if root.childNode(withName: "htAQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulchPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMulchPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulchPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
