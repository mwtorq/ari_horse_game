import SceneKit
import UIKit

/// Soft HT SoftWarmingTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmingTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXGBlooms(on: root)
        addDXGStems(on: root)
        addDXGLeaves(on: root)
        addDXGBees(on: root)
        addDXGDew(on: root)
        addDXGGrass(on: root)
        addDXGButterfly(on: root)
        addDXGStone(on: root)
        addDXGSoil(on: root)
        addDXGCloth(on: root)
        addDXGBase(on: root)
        addDXGShadow(on: root)
        polishSoftWarmingTrayMossCrestMaterials(on: root)
    }

    private static func addDXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmingTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXGStems(on root: SCNNode) {
        if root.childNode(withName: "htDXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmingTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmingTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXGBees(on root: SCNNode) {
        if root.childNode(withName: "htDXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmingTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXGDew(on root: SCNNode) {
        if root.childNode(withName: "htDXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmingTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmingTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmingTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXGStone(on root: SCNNode) {
        if root.childNode(withName: "htDXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmingTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmingTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmingTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXGBase(on root: SCNNode) {
        if root.childNode(withName: "htDXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmingTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWarmingTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmingTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
