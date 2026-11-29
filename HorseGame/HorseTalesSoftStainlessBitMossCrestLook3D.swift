import SceneKit
import UIKit

/// Soft HT SoftStainlessBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStainlessBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXGBlooms(on: root)
        addAXGStems(on: root)
        addAXGLeaves(on: root)
        addAXGBees(on: root)
        addAXGDew(on: root)
        addAXGGrass(on: root)
        addAXGButterfly(on: root)
        addAXGStone(on: root)
        addAXGSoil(on: root)
        addAXGCloth(on: root)
        addAXGBase(on: root)
        addAXGShadow(on: root)
        polishSoftStainlessBitMossCrestMaterials(on: root)
    }

    private static func addAXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStainlessBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXGStems(on root: SCNNode) {
        if root.childNode(withName: "htAXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStainlessBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStainlessBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXGBees(on root: SCNNode) {
        if root.childNode(withName: "htAXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStainlessBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXGDew(on root: SCNNode) {
        if root.childNode(withName: "htAXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStainlessBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStainlessBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStainlessBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXGStone(on root: SCNNode) {
        if root.childNode(withName: "htAXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStainlessBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStainlessBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStainlessBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXGBase(on root: SCNNode) {
        if root.childNode(withName: "htAXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStainlessBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStainlessBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStainlessBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
