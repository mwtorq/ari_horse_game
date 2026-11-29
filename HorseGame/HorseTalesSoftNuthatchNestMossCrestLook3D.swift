import SceneKit
import UIKit

/// Soft HT SoftNuthatchNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNuthatchNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIUBlooms(on: root)
        addBIUStems(on: root)
        addBIULeaves(on: root)
        addBIUBees(on: root)
        addBIUDew(on: root)
        addBIUGrass(on: root)
        addBIUButterfly(on: root)
        addBIUStone(on: root)
        addBIUSoil(on: root)
        addBIUCloth(on: root)
        addBIUBase(on: root)
        addBIUShadow(on: root)
        polishSoftNuthatchNestMossCrestMaterials(on: root)
    }

    private static func addBIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNuthatchNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIUStems(on root: SCNNode) {
        if root.childNode(withName: "htBIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNuthatchNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNuthatchNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIUBees(on root: SCNNode) {
        if root.childNode(withName: "htBIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNuthatchNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIUDew(on root: SCNNode) {
        if root.childNode(withName: "htBIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNuthatchNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNuthatchNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNuthatchNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIUStone(on root: SCNNode) {
        if root.childNode(withName: "htBIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNuthatchNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIUBase(on root: SCNNode) {
        if root.childNode(withName: "htBIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNuthatchNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNuthatchNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
