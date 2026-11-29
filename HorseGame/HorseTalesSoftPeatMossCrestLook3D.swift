import SceneKit
import UIKit

/// Soft HT SoftPeatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPebBlooms(on: root)
        addPebStems(on: root)
        addPebLeaves(on: root)
        addPebBees(on: root)
        addPebDew(on: root)
        addPebGrass(on: root)
        addPebButterfly(on: root)
        addPebStone(on: root)
        addPebSoil(on: root)
        addPebCloth(on: root)
        addPebBase(on: root)
        addPebShadow(on: root)
        polishSoftPeatMossCrestMaterials(on: root)
    }

    private static func addPebBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPebBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPebStems(on root: SCNNode) {
        if root.childNode(withName: "htPebStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPebLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPebLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPebBees(on root: SCNNode) {
        if root.childNode(withName: "htPebBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPebDew(on root: SCNNode) {
        if root.childNode(withName: "htPebDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPebGrass(on root: SCNNode) {
        if root.childNode(withName: "htPebGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPebButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPebButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPebStone(on root: SCNNode) {
        if root.childNode(withName: "htPebStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPebSoil(on root: SCNNode) {
        if root.childNode(withName: "htPebSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPebCloth(on root: SCNNode) {
        if root.childNode(withName: "htPebCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPebBase(on root: SCNNode) {
        if root.childNode(withName: "htPebBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPebShadow(on root: SCNNode) {
        if root.childNode(withName: "htPebShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPebShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPeatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
