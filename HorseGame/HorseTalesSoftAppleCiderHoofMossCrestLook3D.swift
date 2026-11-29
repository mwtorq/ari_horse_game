import SceneKit
import UIKit

/// Soft HT SoftAppleCiderHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAppleCiderHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAUBlooms(on: root)
        addFAUStems(on: root)
        addFAULeaves(on: root)
        addFAUBees(on: root)
        addFAUDew(on: root)
        addFAUGrass(on: root)
        addFAUButterfly(on: root)
        addFAUStone(on: root)
        addFAUSoil(on: root)
        addFAUCloth(on: root)
        addFAUBase(on: root)
        addFAUShadow(on: root)
        polishSoftAppleCiderHoofMossCrestMaterials(on: root)
    }

    private static func addFAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAppleCiderHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAUStems(on root: SCNNode) {
        if root.childNode(withName: "htFAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAppleCiderHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAppleCiderHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAUBees(on root: SCNNode) {
        if root.childNode(withName: "htFAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAppleCiderHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAUDew(on root: SCNNode) {
        if root.childNode(withName: "htFAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAppleCiderHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAppleCiderHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAppleCiderHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAUStone(on root: SCNNode) {
        if root.childNode(withName: "htFAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAppleCiderHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAppleCiderHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAppleCiderHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAUBase(on root: SCNNode) {
        if root.childNode(withName: "htFAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAppleCiderHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAppleCiderHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAppleCiderHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
