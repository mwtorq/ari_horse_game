import SceneKit
import UIKit

/// Soft HT SoftLoquatRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoquatRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANGBlooms(on: root)
        addANGStems(on: root)
        addANGLeaves(on: root)
        addANGBees(on: root)
        addANGDew(on: root)
        addANGGrass(on: root)
        addANGButterfly(on: root)
        addANGStone(on: root)
        addANGSoil(on: root)
        addANGCloth(on: root)
        addANGBase(on: root)
        addANGShadow(on: root)
        polishSoftLoquatRowMossCrestMaterials(on: root)
    }

    private static func addANGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoquatRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANGStems(on root: SCNNode) {
        if root.childNode(withName: "htANGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoquatRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoquatRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANGBees(on root: SCNNode) {
        if root.childNode(withName: "htANGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoquatRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANGDew(on root: SCNNode) {
        if root.childNode(withName: "htANGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoquatRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANGGrass(on root: SCNNode) {
        if root.childNode(withName: "htANGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoquatRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoquatRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANGStone(on root: SCNNode) {
        if root.childNode(withName: "htANGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoquatRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANGSoil(on root: SCNNode) {
        if root.childNode(withName: "htANGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoquatRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANGCloth(on root: SCNNode) {
        if root.childNode(withName: "htANGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoquatRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANGBase(on root: SCNNode) {
        if root.childNode(withName: "htANGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoquatRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANGShadow(on root: SCNNode) {
        if root.childNode(withName: "htANGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLoquatRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoquatRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
