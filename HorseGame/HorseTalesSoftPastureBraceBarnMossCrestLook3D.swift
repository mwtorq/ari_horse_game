import SceneKit
import UIKit

/// Soft HT SoftPastureBraceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureBraceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZCBlooms(on: root)
        addGZCStems(on: root)
        addGZCLeaves(on: root)
        addGZCBees(on: root)
        addGZCDew(on: root)
        addGZCGrass(on: root)
        addGZCButterfly(on: root)
        addGZCStone(on: root)
        addGZCSoil(on: root)
        addGZCCloth(on: root)
        addGZCBase(on: root)
        addGZCShadow(on: root)
        polishSoftPastureBraceBarnMossCrestMaterials(on: root)
    }

    private static func addGZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureBraceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZCStems(on root: SCNNode) {
        if root.childNode(withName: "htGZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureBraceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureBraceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZCBees(on root: SCNNode) {
        if root.childNode(withName: "htGZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureBraceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZCDew(on root: SCNNode) {
        if root.childNode(withName: "htGZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureBraceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureBraceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureBraceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZCStone(on root: SCNNode) {
        if root.childNode(withName: "htGZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureBraceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureBraceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureBraceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZCBase(on root: SCNNode) {
        if root.childNode(withName: "htGZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureBraceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureBraceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureBraceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
