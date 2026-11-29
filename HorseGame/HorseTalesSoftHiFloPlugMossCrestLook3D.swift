import SceneKit
import UIKit

/// Soft HT SoftHiFloPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHiFloPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENQBlooms(on: root)
        addENQStems(on: root)
        addENQLeaves(on: root)
        addENQBees(on: root)
        addENQDew(on: root)
        addENQGrass(on: root)
        addENQButterfly(on: root)
        addENQStone(on: root)
        addENQSoil(on: root)
        addENQCloth(on: root)
        addENQBase(on: root)
        addENQShadow(on: root)
        polishSoftHiFloPlugMossCrestMaterials(on: root)
    }

    private static func addENQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHiFloPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENQStems(on root: SCNNode) {
        if root.childNode(withName: "htENQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHiFloPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHiFloPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENQBees(on root: SCNNode) {
        if root.childNode(withName: "htENQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHiFloPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENQDew(on root: SCNNode) {
        if root.childNode(withName: "htENQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHiFloPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENQGrass(on root: SCNNode) {
        if root.childNode(withName: "htENQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHiFloPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHiFloPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENQStone(on root: SCNNode) {
        if root.childNode(withName: "htENQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHiFloPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENQSoil(on root: SCNNode) {
        if root.childNode(withName: "htENQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHiFloPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENQCloth(on root: SCNNode) {
        if root.childNode(withName: "htENQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHiFloPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENQBase(on root: SCNNode) {
        if root.childNode(withName: "htENQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHiFloPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENQShadow(on root: SCNNode) {
        if root.childNode(withName: "htENQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHiFloPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHiFloPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
