import SceneKit
import UIKit

/// Soft HT SoftIronworkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronworkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWGBlooms(on: root)
        addEWGStems(on: root)
        addEWGLeaves(on: root)
        addEWGBees(on: root)
        addEWGDew(on: root)
        addEWGGrass(on: root)
        addEWGButterfly(on: root)
        addEWGStone(on: root)
        addEWGSoil(on: root)
        addEWGCloth(on: root)
        addEWGBase(on: root)
        addEWGShadow(on: root)
        polishSoftIronworkerMossCrestMaterials(on: root)
    }

    private static func addEWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronworkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWGStems(on root: SCNNode) {
        if root.childNode(withName: "htEWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronworkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronworkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWGBees(on root: SCNNode) {
        if root.childNode(withName: "htEWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronworkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWGDew(on root: SCNNode) {
        if root.childNode(withName: "htEWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronworkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronworkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronworkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWGStone(on root: SCNNode) {
        if root.childNode(withName: "htEWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronworkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIronworkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIronworkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWGBase(on root: SCNNode) {
        if root.childNode(withName: "htEWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIronworkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIronworkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronworkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
