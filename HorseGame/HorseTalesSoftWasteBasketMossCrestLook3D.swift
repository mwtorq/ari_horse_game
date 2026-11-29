import SceneKit
import UIKit

/// Soft HT SoftWasteBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWasteBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZGBlooms(on: root)
        addDZGStems(on: root)
        addDZGLeaves(on: root)
        addDZGBees(on: root)
        addDZGDew(on: root)
        addDZGGrass(on: root)
        addDZGButterfly(on: root)
        addDZGStone(on: root)
        addDZGSoil(on: root)
        addDZGCloth(on: root)
        addDZGBase(on: root)
        addDZGShadow(on: root)
        polishSoftWasteBasketMossCrestMaterials(on: root)
    }

    private static func addDZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWasteBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZGStems(on root: SCNNode) {
        if root.childNode(withName: "htDZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWasteBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWasteBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZGBees(on root: SCNNode) {
        if root.childNode(withName: "htDZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWasteBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZGDew(on root: SCNNode) {
        if root.childNode(withName: "htDZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWasteBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWasteBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWasteBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZGStone(on root: SCNNode) {
        if root.childNode(withName: "htDZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWasteBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasteBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasteBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZGBase(on root: SCNNode) {
        if root.childNode(withName: "htDZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasteBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWasteBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWasteBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
