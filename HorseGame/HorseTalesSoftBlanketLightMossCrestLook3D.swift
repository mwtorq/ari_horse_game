import SceneKit
import UIKit

/// Soft HT SoftBlanketLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRGBlooms(on: root)
        addHRGStems(on: root)
        addHRGLeaves(on: root)
        addHRGBees(on: root)
        addHRGDew(on: root)
        addHRGGrass(on: root)
        addHRGButterfly(on: root)
        addHRGStone(on: root)
        addHRGSoil(on: root)
        addHRGCloth(on: root)
        addHRGBase(on: root)
        addHRGShadow(on: root)
        polishSoftBlanketLightMossCrestMaterials(on: root)
    }

    private static func addHRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRGStems(on root: SCNNode) {
        if root.childNode(withName: "htHRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRGBees(on root: SCNNode) {
        if root.childNode(withName: "htHRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRGDew(on root: SCNNode) {
        if root.childNode(withName: "htHRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRGStone(on root: SCNNode) {
        if root.childNode(withName: "htHRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRGBase(on root: SCNNode) {
        if root.childNode(withName: "htHRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
