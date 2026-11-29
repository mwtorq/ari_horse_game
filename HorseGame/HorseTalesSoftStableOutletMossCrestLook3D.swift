import SceneKit
import UIKit

/// Soft HT SoftStableOutletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableOutletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSGBlooms(on: root)
        addGSGStems(on: root)
        addGSGLeaves(on: root)
        addGSGBees(on: root)
        addGSGDew(on: root)
        addGSGGrass(on: root)
        addGSGButterfly(on: root)
        addGSGStone(on: root)
        addGSGSoil(on: root)
        addGSGCloth(on: root)
        addGSGBase(on: root)
        addGSGShadow(on: root)
        polishSoftStableOutletMossCrestMaterials(on: root)
    }

    private static func addGSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableOutletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSGStems(on root: SCNNode) {
        if root.childNode(withName: "htGSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableOutletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableOutletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSGBees(on root: SCNNode) {
        if root.childNode(withName: "htGSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableOutletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSGDew(on root: SCNNode) {
        if root.childNode(withName: "htGSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableOutletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableOutletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableOutletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSGStone(on root: SCNNode) {
        if root.childNode(withName: "htGSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableOutletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableOutletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableOutletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSGBase(on root: SCNNode) {
        if root.childNode(withName: "htGSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableOutletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableOutletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableOutletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
