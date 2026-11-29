import SceneKit
import UIKit

/// Soft HT SoftYellowlegsNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowlegsNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMGBlooms(on: root)
        addBMGStems(on: root)
        addBMGLeaves(on: root)
        addBMGBees(on: root)
        addBMGDew(on: root)
        addBMGGrass(on: root)
        addBMGButterfly(on: root)
        addBMGStone(on: root)
        addBMGSoil(on: root)
        addBMGCloth(on: root)
        addBMGBase(on: root)
        addBMGShadow(on: root)
        polishSoftYellowlegsNestMossCrestMaterials(on: root)
    }

    private static func addBMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowlegsNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMGStems(on root: SCNNode) {
        if root.childNode(withName: "htBMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowlegsNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowlegsNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMGBees(on root: SCNNode) {
        if root.childNode(withName: "htBMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowlegsNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMGDew(on root: SCNNode) {
        if root.childNode(withName: "htBMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowlegsNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowlegsNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowlegsNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMGStone(on root: SCNNode) {
        if root.childNode(withName: "htBMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowlegsNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowlegsNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowlegsNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMGBase(on root: SCNNode) {
        if root.childNode(withName: "htBMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowlegsNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowlegsNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowlegsNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
