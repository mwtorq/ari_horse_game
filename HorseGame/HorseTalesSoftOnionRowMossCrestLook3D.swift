import SceneKit
import UIKit

/// Soft HT SoftOnionRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOnionRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHQBlooms(on: root)
        addAHQStems(on: root)
        addAHQLeaves(on: root)
        addAHQBees(on: root)
        addAHQDew(on: root)
        addAHQGrass(on: root)
        addAHQButterfly(on: root)
        addAHQStone(on: root)
        addAHQSoil(on: root)
        addAHQCloth(on: root)
        addAHQBase(on: root)
        addAHQShadow(on: root)
        polishSoftOnionRowMossCrestMaterials(on: root)
    }

    private static func addAHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOnionRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHQStems(on root: SCNNode) {
        if root.childNode(withName: "htAHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOnionRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOnionRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHQBees(on root: SCNNode) {
        if root.childNode(withName: "htAHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOnionRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHQDew(on root: SCNNode) {
        if root.childNode(withName: "htAHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOnionRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOnionRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOnionRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHQStone(on root: SCNNode) {
        if root.childNode(withName: "htAHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOnionRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOnionRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOnionRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHQBase(on root: SCNNode) {
        if root.childNode(withName: "htAHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOnionRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOnionRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOnionRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
