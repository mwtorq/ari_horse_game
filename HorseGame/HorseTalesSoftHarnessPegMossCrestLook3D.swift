import SceneKit
import UIKit

/// Soft HT SoftHarnessPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarnessPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWUBlooms(on: root)
        addBWUStems(on: root)
        addBWULeaves(on: root)
        addBWUBees(on: root)
        addBWUDew(on: root)
        addBWUGrass(on: root)
        addBWUButterfly(on: root)
        addBWUStone(on: root)
        addBWUSoil(on: root)
        addBWUCloth(on: root)
        addBWUBase(on: root)
        addBWUShadow(on: root)
        polishSoftHarnessPegMossCrestMaterials(on: root)
    }

    private static func addBWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarnessPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWUStems(on root: SCNNode) {
        if root.childNode(withName: "htBWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarnessPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarnessPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWUBees(on root: SCNNode) {
        if root.childNode(withName: "htBWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarnessPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWUDew(on root: SCNNode) {
        if root.childNode(withName: "htBWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarnessPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarnessPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarnessPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWUStone(on root: SCNNode) {
        if root.childNode(withName: "htBWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarnessPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarnessPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarnessPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWUBase(on root: SCNNode) {
        if root.childNode(withName: "htBWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarnessPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarnessPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarnessPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
