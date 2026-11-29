import SceneKit
import UIKit

/// Soft HT SoftNuthatchBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNuthatchBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHGBlooms(on: root)
        addBHGStems(on: root)
        addBHGLeaves(on: root)
        addBHGBees(on: root)
        addBHGDew(on: root)
        addBHGGrass(on: root)
        addBHGButterfly(on: root)
        addBHGStone(on: root)
        addBHGSoil(on: root)
        addBHGCloth(on: root)
        addBHGBase(on: root)
        addBHGShadow(on: root)
        polishSoftNuthatchBoxMossCrestMaterials(on: root)
    }

    private static func addBHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNuthatchBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHGStems(on root: SCNNode) {
        if root.childNode(withName: "htBHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNuthatchBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNuthatchBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHGBees(on root: SCNNode) {
        if root.childNode(withName: "htBHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNuthatchBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHGDew(on root: SCNNode) {
        if root.childNode(withName: "htBHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNuthatchBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNuthatchBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNuthatchBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHGStone(on root: SCNNode) {
        if root.childNode(withName: "htBHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNuthatchBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHGBase(on root: SCNNode) {
        if root.childNode(withName: "htBHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNuthatchBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
