import SceneKit
import UIKit

/// Soft HT SoftAlushieldSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlushieldSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDGBlooms(on: root)
        addFDGStems(on: root)
        addFDGLeaves(on: root)
        addFDGBees(on: root)
        addFDGDew(on: root)
        addFDGGrass(on: root)
        addFDGButterfly(on: root)
        addFDGStone(on: root)
        addFDGSoil(on: root)
        addFDGCloth(on: root)
        addFDGBase(on: root)
        addFDGShadow(on: root)
        polishSoftAlushieldSprayMossCrestMaterials(on: root)
    }

    private static func addFDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlushieldSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDGStems(on root: SCNNode) {
        if root.childNode(withName: "htFDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlushieldSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlushieldSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDGBees(on root: SCNNode) {
        if root.childNode(withName: "htFDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlushieldSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDGDew(on root: SCNNode) {
        if root.childNode(withName: "htFDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlushieldSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlushieldSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlushieldSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDGStone(on root: SCNNode) {
        if root.childNode(withName: "htFDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlushieldSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlushieldSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlushieldSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDGBase(on root: SCNNode) {
        if root.childNode(withName: "htFDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlushieldSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAlushieldSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlushieldSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
