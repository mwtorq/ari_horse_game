import SceneKit
import UIKit

/// Soft HT SoftGiantRuntMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGiantRuntMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQGBlooms(on: root)
        addBQGStems(on: root)
        addBQGLeaves(on: root)
        addBQGBees(on: root)
        addBQGDew(on: root)
        addBQGGrass(on: root)
        addBQGButterfly(on: root)
        addBQGStone(on: root)
        addBQGSoil(on: root)
        addBQGCloth(on: root)
        addBQGBase(on: root)
        addBQGShadow(on: root)
        polishSoftGiantRuntMossCrestMaterials(on: root)
    }

    private static func addBQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGiantRuntMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQGStems(on root: SCNNode) {
        if root.childNode(withName: "htBQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGiantRuntMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGiantRuntMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQGBees(on root: SCNNode) {
        if root.childNode(withName: "htBQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGiantRuntMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQGDew(on root: SCNNode) {
        if root.childNode(withName: "htBQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGiantRuntMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGiantRuntMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGiantRuntMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQGStone(on root: SCNNode) {
        if root.childNode(withName: "htBQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGiantRuntMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantRuntMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantRuntMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQGBase(on root: SCNNode) {
        if root.childNode(withName: "htBQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantRuntMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantRuntMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGiantRuntMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
