import SceneKit
import UIKit

/// Soft HT SoftBootBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFGBlooms(on: root)
        addIFGStems(on: root)
        addIFGLeaves(on: root)
        addIFGBees(on: root)
        addIFGDew(on: root)
        addIFGGrass(on: root)
        addIFGButterfly(on: root)
        addIFGStone(on: root)
        addIFGSoil(on: root)
        addIFGCloth(on: root)
        addIFGBase(on: root)
        addIFGShadow(on: root)
        polishSoftBootBagBarnMossCrestMaterials(on: root)
    }

    private static func addIFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFGStems(on root: SCNNode) {
        if root.childNode(withName: "htIFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFGBees(on root: SCNNode) {
        if root.childNode(withName: "htIFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFGDew(on root: SCNNode) {
        if root.childNode(withName: "htIFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFGStone(on root: SCNNode) {
        if root.childNode(withName: "htIFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFGBase(on root: SCNNode) {
        if root.childNode(withName: "htIFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
