import SceneKit
import UIKit

/// Soft HT SoftChimneySwiftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChimneySwiftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHOBlooms(on: root)
        addBHOStems(on: root)
        addBHOLeaves(on: root)
        addBHOBees(on: root)
        addBHODew(on: root)
        addBHOGrass(on: root)
        addBHOButterfly(on: root)
        addBHOStone(on: root)
        addBHOSoil(on: root)
        addBHOCloth(on: root)
        addBHOBase(on: root)
        addBHOShadow(on: root)
        polishSoftChimneySwiftMossCrestMaterials(on: root)
    }

    private static func addBHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChimneySwiftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHOStems(on root: SCNNode) {
        if root.childNode(withName: "htBHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChimneySwiftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChimneySwiftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHOBees(on root: SCNNode) {
        if root.childNode(withName: "htBHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChimneySwiftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHODew(on root: SCNNode) {
        if root.childNode(withName: "htBHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChimneySwiftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChimneySwiftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChimneySwiftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHOStone(on root: SCNNode) {
        if root.childNode(withName: "htBHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChimneySwiftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChimneySwiftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChimneySwiftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHOBase(on root: SCNNode) {
        if root.childNode(withName: "htBHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChimneySwiftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChimneySwiftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChimneySwiftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
