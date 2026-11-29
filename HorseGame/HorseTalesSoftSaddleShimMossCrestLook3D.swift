import SceneKit
import UIKit

/// Soft HT SoftSaddleShimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleShimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQCBlooms(on: root)
        addHQCStems(on: root)
        addHQCLeaves(on: root)
        addHQCBees(on: root)
        addHQCDew(on: root)
        addHQCGrass(on: root)
        addHQCButterfly(on: root)
        addHQCStone(on: root)
        addHQCSoil(on: root)
        addHQCCloth(on: root)
        addHQCBase(on: root)
        addHQCShadow(on: root)
        polishSoftSaddleShimMossCrestMaterials(on: root)
    }

    private static func addHQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleShimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQCStems(on root: SCNNode) {
        if root.childNode(withName: "htHQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleShimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleShimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQCBees(on root: SCNNode) {
        if root.childNode(withName: "htHQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleShimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQCDew(on root: SCNNode) {
        if root.childNode(withName: "htHQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleShimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleShimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleShimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQCStone(on root: SCNNode) {
        if root.childNode(withName: "htHQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleShimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleShimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleShimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQCBase(on root: SCNNode) {
        if root.childNode(withName: "htHQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleShimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleShimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleShimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
