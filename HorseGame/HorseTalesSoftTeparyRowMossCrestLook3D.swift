import SceneKit
import UIKit

/// Soft HT SoftTeparyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeparyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADQBlooms(on: root)
        addADQStems(on: root)
        addADQLeaves(on: root)
        addADQBees(on: root)
        addADQDew(on: root)
        addADQGrass(on: root)
        addADQButterfly(on: root)
        addADQStone(on: root)
        addADQSoil(on: root)
        addADQCloth(on: root)
        addADQBase(on: root)
        addADQShadow(on: root)
        polishSoftTeparyRowMossCrestMaterials(on: root)
    }

    private static func addADQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeparyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADQStems(on root: SCNNode) {
        if root.childNode(withName: "htADQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeparyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeparyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADQBees(on root: SCNNode) {
        if root.childNode(withName: "htADQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeparyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADQDew(on root: SCNNode) {
        if root.childNode(withName: "htADQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeparyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADQGrass(on root: SCNNode) {
        if root.childNode(withName: "htADQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeparyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeparyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADQStone(on root: SCNNode) {
        if root.childNode(withName: "htADQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeparyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADQSoil(on root: SCNNode) {
        if root.childNode(withName: "htADQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTeparyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADQCloth(on root: SCNNode) {
        if root.childNode(withName: "htADQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTeparyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADQBase(on root: SCNNode) {
        if root.childNode(withName: "htADQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTeparyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADQShadow(on root: SCNNode) {
        if root.childNode(withName: "htADQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTeparyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeparyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
