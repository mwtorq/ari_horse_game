import SceneKit
import UIKit

/// Soft HT SoftHeathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHebBlooms(on: root)
        addHebStems(on: root)
        addHebLeaves(on: root)
        addHebBees(on: root)
        addHebDew(on: root)
        addHebGrass(on: root)
        addHebButterfly(on: root)
        addHebStone(on: root)
        addHebSoil(on: root)
        addHebCloth(on: root)
        addHebBase(on: root)
        addHebShadow(on: root)
        polishSoftHeathMossCrestMaterials(on: root)
    }

    private static func addHebBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHebBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHebStems(on root: SCNNode) {
        if root.childNode(withName: "htHebStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHebLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHebLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHebBees(on root: SCNNode) {
        if root.childNode(withName: "htHebBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHebDew(on root: SCNNode) {
        if root.childNode(withName: "htHebDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHebGrass(on root: SCNNode) {
        if root.childNode(withName: "htHebGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHebButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHebButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHebStone(on root: SCNNode) {
        if root.childNode(withName: "htHebStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHebSoil(on root: SCNNode) {
        if root.childNode(withName: "htHebSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHebCloth(on root: SCNNode) {
        if root.childNode(withName: "htHebCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHebBase(on root: SCNNode) {
        if root.childNode(withName: "htHebBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHebShadow(on root: SCNNode) {
        if root.childNode(withName: "htHebShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHebShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
