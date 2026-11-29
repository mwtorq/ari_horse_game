import SceneKit
import UIKit

/// Soft HT SoftSageRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSageRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHGBlooms(on: root)
        addAHGStems(on: root)
        addAHGLeaves(on: root)
        addAHGBees(on: root)
        addAHGDew(on: root)
        addAHGGrass(on: root)
        addAHGButterfly(on: root)
        addAHGStone(on: root)
        addAHGSoil(on: root)
        addAHGCloth(on: root)
        addAHGBase(on: root)
        addAHGShadow(on: root)
        polishSoftSageRowMossCrestMaterials(on: root)
    }

    private static func addAHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSageRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHGStems(on root: SCNNode) {
        if root.childNode(withName: "htAHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSageRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSageRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHGBees(on root: SCNNode) {
        if root.childNode(withName: "htAHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSageRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHGDew(on root: SCNNode) {
        if root.childNode(withName: "htAHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSageRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSageRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSageRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHGStone(on root: SCNNode) {
        if root.childNode(withName: "htAHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSageRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSageRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSageRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHGBase(on root: SCNNode) {
        if root.childNode(withName: "htAHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSageRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSageRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSageRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
