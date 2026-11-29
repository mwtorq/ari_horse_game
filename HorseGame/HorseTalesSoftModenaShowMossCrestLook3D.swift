import SceneKit
import UIKit

/// Soft HT SoftModenaShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftModenaShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQOBlooms(on: root)
        addBQOStems(on: root)
        addBQOLeaves(on: root)
        addBQOBees(on: root)
        addBQODew(on: root)
        addBQOGrass(on: root)
        addBQOButterfly(on: root)
        addBQOStone(on: root)
        addBQOSoil(on: root)
        addBQOCloth(on: root)
        addBQOBase(on: root)
        addBQOShadow(on: root)
        polishSoftModenaShowMossCrestMaterials(on: root)
    }

    private static func addBQOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softModenaShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQOStems(on root: SCNNode) {
        if root.childNode(withName: "htBQOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softModenaShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softModenaShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQOBees(on root: SCNNode) {
        if root.childNode(withName: "htBQOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softModenaShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQODew(on root: SCNNode) {
        if root.childNode(withName: "htBQODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softModenaShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softModenaShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softModenaShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQOStone(on root: SCNNode) {
        if root.childNode(withName: "htBQOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softModenaShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softModenaShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softModenaShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQOBase(on root: SCNNode) {
        if root.childNode(withName: "htBQOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softModenaShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softModenaShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftModenaShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
