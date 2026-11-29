import SceneKit
import UIKit

/// Soft HT SoftHexNippleAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHexNippleAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENGBlooms(on: root)
        addENGStems(on: root)
        addENGLeaves(on: root)
        addENGBees(on: root)
        addENGDew(on: root)
        addENGGrass(on: root)
        addENGButterfly(on: root)
        addENGStone(on: root)
        addENGSoil(on: root)
        addENGCloth(on: root)
        addENGBase(on: root)
        addENGShadow(on: root)
        polishSoftHexNippleAirMossCrestMaterials(on: root)
    }

    private static func addENGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHexNippleAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENGStems(on root: SCNNode) {
        if root.childNode(withName: "htENGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHexNippleAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHexNippleAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENGBees(on root: SCNNode) {
        if root.childNode(withName: "htENGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHexNippleAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENGDew(on root: SCNNode) {
        if root.childNode(withName: "htENGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHexNippleAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENGGrass(on root: SCNNode) {
        if root.childNode(withName: "htENGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHexNippleAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHexNippleAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENGStone(on root: SCNNode) {
        if root.childNode(withName: "htENGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHexNippleAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENGSoil(on root: SCNNode) {
        if root.childNode(withName: "htENGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHexNippleAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENGCloth(on root: SCNNode) {
        if root.childNode(withName: "htENGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHexNippleAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENGBase(on root: SCNNode) {
        if root.childNode(withName: "htENGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHexNippleAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENGShadow(on root: SCNNode) {
        if root.childNode(withName: "htENGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHexNippleAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHexNippleAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
