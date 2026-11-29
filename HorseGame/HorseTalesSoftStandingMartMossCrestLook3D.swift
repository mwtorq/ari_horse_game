import SceneKit
import UIKit

/// Soft HT SoftStandingMartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStandingMartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVGBlooms(on: root)
        addBVGStems(on: root)
        addBVGLeaves(on: root)
        addBVGBees(on: root)
        addBVGDew(on: root)
        addBVGGrass(on: root)
        addBVGButterfly(on: root)
        addBVGStone(on: root)
        addBVGSoil(on: root)
        addBVGCloth(on: root)
        addBVGBase(on: root)
        addBVGShadow(on: root)
        polishSoftStandingMartMossCrestMaterials(on: root)
    }

    private static func addBVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStandingMartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVGStems(on root: SCNNode) {
        if root.childNode(withName: "htBVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStandingMartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStandingMartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVGBees(on root: SCNNode) {
        if root.childNode(withName: "htBVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStandingMartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVGDew(on root: SCNNode) {
        if root.childNode(withName: "htBVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStandingMartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStandingMartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStandingMartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVGStone(on root: SCNNode) {
        if root.childNode(withName: "htBVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStandingMartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStandingMartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStandingMartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVGBase(on root: SCNNode) {
        if root.childNode(withName: "htBVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStandingMartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStandingMartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStandingMartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
