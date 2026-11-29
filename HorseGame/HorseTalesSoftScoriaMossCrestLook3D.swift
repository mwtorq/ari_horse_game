import SceneKit
import UIKit

/// Soft HT SoftScoriaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScoriaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEouBlooms(on: root)
        addEouStems(on: root)
        addEouLeaves(on: root)
        addEouBees(on: root)
        addEouDew(on: root)
        addEouGrass(on: root)
        addEouButterfly(on: root)
        addEouStone(on: root)
        addEouSoil(on: root)
        addEouCloth(on: root)
        addEouBase(on: root)
        addEouShadow(on: root)
        polishSoftScoriaMossCrestMaterials(on: root)
    }

    private static func addEouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScoriaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEouStems(on root: SCNNode) {
        if root.childNode(withName: "htEouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScoriaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScoriaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEouBees(on root: SCNNode) {
        if root.childNode(withName: "htEouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScoriaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEouDew(on root: SCNNode) {
        if root.childNode(withName: "htEouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScoriaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEouGrass(on root: SCNNode) {
        if root.childNode(withName: "htEouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScoriaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScoriaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEouStone(on root: SCNNode) {
        if root.childNode(withName: "htEouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScoriaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEouSoil(on root: SCNNode) {
        if root.childNode(withName: "htEouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScoriaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEouCloth(on root: SCNNode) {
        if root.childNode(withName: "htEouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScoriaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEouBase(on root: SCNNode) {
        if root.childNode(withName: "htEouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScoriaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEouShadow(on root: SCNNode) {
        if root.childNode(withName: "htEouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEouShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScoriaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScoriaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
