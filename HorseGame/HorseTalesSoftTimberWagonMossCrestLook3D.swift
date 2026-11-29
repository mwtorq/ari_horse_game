import SceneKit
import UIKit

/// Soft HT SoftTimberWagonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimberWagonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZUBlooms(on: root)
        addBZUStems(on: root)
        addBZULeaves(on: root)
        addBZUBees(on: root)
        addBZUDew(on: root)
        addBZUGrass(on: root)
        addBZUButterfly(on: root)
        addBZUStone(on: root)
        addBZUSoil(on: root)
        addBZUCloth(on: root)
        addBZUBase(on: root)
        addBZUShadow(on: root)
        polishSoftTimberWagonMossCrestMaterials(on: root)
    }

    private static func addBZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimberWagonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZUStems(on root: SCNNode) {
        if root.childNode(withName: "htBZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimberWagonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimberWagonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZUBees(on root: SCNNode) {
        if root.childNode(withName: "htBZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimberWagonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZUDew(on root: SCNNode) {
        if root.childNode(withName: "htBZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimberWagonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimberWagonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimberWagonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZUStone(on root: SCNNode) {
        if root.childNode(withName: "htBZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimberWagonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTimberWagonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTimberWagonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZUBase(on root: SCNNode) {
        if root.childNode(withName: "htBZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTimberWagonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTimberWagonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimberWagonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
