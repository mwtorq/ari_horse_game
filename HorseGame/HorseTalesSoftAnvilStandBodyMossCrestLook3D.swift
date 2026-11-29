import SceneKit
import UIKit

/// Soft HT SoftAnvilStandBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnvilStandBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUQBlooms(on: root)
        addEUQStems(on: root)
        addEUQLeaves(on: root)
        addEUQBees(on: root)
        addEUQDew(on: root)
        addEUQGrass(on: root)
        addEUQButterfly(on: root)
        addEUQStone(on: root)
        addEUQSoil(on: root)
        addEUQCloth(on: root)
        addEUQBase(on: root)
        addEUQShadow(on: root)
        polishSoftAnvilStandBodyMossCrestMaterials(on: root)
    }

    private static func addEUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnvilStandBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUQStems(on root: SCNNode) {
        if root.childNode(withName: "htEUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnvilStandBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnvilStandBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUQBees(on root: SCNNode) {
        if root.childNode(withName: "htEUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnvilStandBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUQDew(on root: SCNNode) {
        if root.childNode(withName: "htEUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnvilStandBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnvilStandBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnvilStandBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUQStone(on root: SCNNode) {
        if root.childNode(withName: "htEUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnvilStandBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnvilStandBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnvilStandBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUQBase(on root: SCNNode) {
        if root.childNode(withName: "htEUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnvilStandBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAnvilStandBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnvilStandBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
