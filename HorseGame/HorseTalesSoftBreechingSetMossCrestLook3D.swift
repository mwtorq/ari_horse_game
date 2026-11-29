import SceneKit
import UIKit

/// Soft HT SoftBreechingSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechingSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVZBlooms(on: root)
        addBVZStems(on: root)
        addBVZLeaves(on: root)
        addBVZBees(on: root)
        addBVZDew(on: root)
        addBVZGrass(on: root)
        addBVZButterfly(on: root)
        addBVZStone(on: root)
        addBVZSoil(on: root)
        addBVZCloth(on: root)
        addBVZBase(on: root)
        addBVZShadow(on: root)
        polishSoftBreechingSetMossCrestMaterials(on: root)
    }

    private static func addBVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechingSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVZStems(on root: SCNNode) {
        if root.childNode(withName: "htBVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechingSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechingSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVZBees(on root: SCNNode) {
        if root.childNode(withName: "htBVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechingSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVZDew(on root: SCNNode) {
        if root.childNode(withName: "htBVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechingSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechingSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechingSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVZStone(on root: SCNNode) {
        if root.childNode(withName: "htBVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechingSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechingSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechingSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVZBase(on root: SCNNode) {
        if root.childNode(withName: "htBVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechingSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVZShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechingSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechingSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
