import SceneKit
import UIKit

/// Soft HT SoftManureScreenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureScreenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYCBlooms(on: root)
        addGYCStems(on: root)
        addGYCLeaves(on: root)
        addGYCBees(on: root)
        addGYCDew(on: root)
        addGYCGrass(on: root)
        addGYCButterfly(on: root)
        addGYCStone(on: root)
        addGYCSoil(on: root)
        addGYCCloth(on: root)
        addGYCBase(on: root)
        addGYCShadow(on: root)
        polishSoftManureScreenMossCrestMaterials(on: root)
    }

    private static func addGYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureScreenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYCStems(on root: SCNNode) {
        if root.childNode(withName: "htGYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureScreenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureScreenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYCBees(on root: SCNNode) {
        if root.childNode(withName: "htGYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureScreenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYCDew(on root: SCNNode) {
        if root.childNode(withName: "htGYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureScreenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureScreenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureScreenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYCStone(on root: SCNNode) {
        if root.childNode(withName: "htGYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureScreenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureScreenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureScreenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYCBase(on root: SCNNode) {
        if root.childNode(withName: "htGYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureScreenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManureScreenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureScreenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
