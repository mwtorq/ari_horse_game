import SceneKit
import UIKit

/// Soft HT SoftKrummholzMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKrummholzMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEkwBlooms(on: root)
        addEkwStems(on: root)
        addEkwLeaves(on: root)
        addEkwBees(on: root)
        addEkwDew(on: root)
        addEkwGrass(on: root)
        addEkwButterfly(on: root)
        addEkwStone(on: root)
        addEkwSoil(on: root)
        addEkwCloth(on: root)
        addEkwBase(on: root)
        addEkwShadow(on: root)
        polishSoftKrummholzMossCrestMaterials(on: root)
    }

    private static func addEkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softKrummholzMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkwStems(on root: SCNNode) {
        if root.childNode(withName: "htEkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softKrummholzMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softKrummholzMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEkwBees(on root: SCNNode) {
        if root.childNode(withName: "htEkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softKrummholzMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkwDew(on root: SCNNode) {
        if root.childNode(withName: "htEkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softKrummholzMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softKrummholzMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softKrummholzMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkwStone(on root: SCNNode) {
        if root.childNode(withName: "htEkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softKrummholzMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKrummholzMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKrummholzMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkwBase(on root: SCNNode) {
        if root.childNode(withName: "htEkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKrummholzMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKrummholzMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKrummholzMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
