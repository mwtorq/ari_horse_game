import SceneKit
import UIKit

/// Soft HT SoftFluxCoreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFluxCoreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJCBlooms(on: root)
        addEJCStems(on: root)
        addEJCLeaves(on: root)
        addEJCBees(on: root)
        addEJCDew(on: root)
        addEJCGrass(on: root)
        addEJCButterfly(on: root)
        addEJCStone(on: root)
        addEJCSoil(on: root)
        addEJCCloth(on: root)
        addEJCBase(on: root)
        addEJCShadow(on: root)
        polishSoftFluxCoreMossCrestMaterials(on: root)
    }

    private static func addEJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFluxCoreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJCStems(on root: SCNNode) {
        if root.childNode(withName: "htEJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFluxCoreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFluxCoreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJCBees(on root: SCNNode) {
        if root.childNode(withName: "htEJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFluxCoreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJCDew(on root: SCNNode) {
        if root.childNode(withName: "htEJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFluxCoreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFluxCoreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFluxCoreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJCStone(on root: SCNNode) {
        if root.childNode(withName: "htEJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFluxCoreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFluxCoreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFluxCoreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJCBase(on root: SCNNode) {
        if root.childNode(withName: "htEJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFluxCoreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFluxCoreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFluxCoreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
