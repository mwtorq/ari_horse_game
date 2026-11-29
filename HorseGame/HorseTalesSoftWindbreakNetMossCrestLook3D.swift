import SceneKit
import UIKit

/// Soft HT SoftWindbreakNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindbreakNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQCBlooms(on: root)
        addDQCStems(on: root)
        addDQCLeaves(on: root)
        addDQCBees(on: root)
        addDQCDew(on: root)
        addDQCGrass(on: root)
        addDQCButterfly(on: root)
        addDQCStone(on: root)
        addDQCSoil(on: root)
        addDQCCloth(on: root)
        addDQCBase(on: root)
        addDQCShadow(on: root)
        polishSoftWindbreakNetMossCrestMaterials(on: root)
    }

    private static func addDQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindbreakNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQCStems(on root: SCNNode) {
        if root.childNode(withName: "htDQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindbreakNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindbreakNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQCBees(on root: SCNNode) {
        if root.childNode(withName: "htDQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindbreakNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQCDew(on root: SCNNode) {
        if root.childNode(withName: "htDQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindbreakNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindbreakNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindbreakNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQCStone(on root: SCNNode) {
        if root.childNode(withName: "htDQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindbreakNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWindbreakNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWindbreakNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQCBase(on root: SCNNode) {
        if root.childNode(withName: "htDQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWindbreakNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWindbreakNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindbreakNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
