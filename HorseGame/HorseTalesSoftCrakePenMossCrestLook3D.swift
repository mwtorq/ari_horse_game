import SceneKit
import UIKit

/// Soft HT SoftCrakePenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrakePenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNZBlooms(on: root)
        addBNZStems(on: root)
        addBNZLeaves(on: root)
        addBNZBees(on: root)
        addBNZDew(on: root)
        addBNZGrass(on: root)
        addBNZButterfly(on: root)
        addBNZStone(on: root)
        addBNZSoil(on: root)
        addBNZCloth(on: root)
        addBNZBase(on: root)
        addBNZShadow(on: root)
        polishSoftCrakePenMossCrestMaterials(on: root)
    }

    private static func addBNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrakePenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNZStems(on root: SCNNode) {
        if root.childNode(withName: "htBNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrakePenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrakePenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNZBees(on root: SCNNode) {
        if root.childNode(withName: "htBNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrakePenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNZDew(on root: SCNNode) {
        if root.childNode(withName: "htBNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrakePenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrakePenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrakePenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNZStone(on root: SCNNode) {
        if root.childNode(withName: "htBNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrakePenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrakePenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrakePenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNZBase(on root: SCNNode) {
        if root.childNode(withName: "htBNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrakePenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrakePenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrakePenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
