import SceneKit
import UIKit

/// Soft HT SoftBadgeFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNGBlooms(on: root)
        addJNGStems(on: root)
        addJNGLeaves(on: root)
        addJNGBees(on: root)
        addJNGDew(on: root)
        addJNGGrass(on: root)
        addJNGButterfly(on: root)
        addJNGStone(on: root)
        addJNGSoil(on: root)
        addJNGCloth(on: root)
        addJNGBase(on: root)
        addJNGShadow(on: root)
        polishSoftBadgeFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNGStems(on root: SCNNode) {
        if root.childNode(withName: "htJNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNGBees(on root: SCNNode) {
        if root.childNode(withName: "htJNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNGDew(on root: SCNNode) {
        if root.childNode(withName: "htJNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNGStone(on root: SCNNode) {
        if root.childNode(withName: "htJNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNGBase(on root: SCNNode) {
        if root.childNode(withName: "htJNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
