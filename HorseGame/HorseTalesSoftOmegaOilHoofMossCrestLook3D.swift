import SceneKit
import UIKit

/// Soft HT SoftOmegaOilHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOmegaOilHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEUBlooms(on: root)
        addFEUStems(on: root)
        addFEULeaves(on: root)
        addFEUBees(on: root)
        addFEUDew(on: root)
        addFEUGrass(on: root)
        addFEUButterfly(on: root)
        addFEUStone(on: root)
        addFEUSoil(on: root)
        addFEUCloth(on: root)
        addFEUBase(on: root)
        addFEUShadow(on: root)
        polishSoftOmegaOilHoofMossCrestMaterials(on: root)
    }

    private static func addFEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOmegaOilHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEUStems(on root: SCNNode) {
        if root.childNode(withName: "htFEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOmegaOilHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOmegaOilHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEUBees(on root: SCNNode) {
        if root.childNode(withName: "htFEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOmegaOilHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEUDew(on root: SCNNode) {
        if root.childNode(withName: "htFEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOmegaOilHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOmegaOilHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOmegaOilHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEUStone(on root: SCNNode) {
        if root.childNode(withName: "htFEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOmegaOilHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOmegaOilHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOmegaOilHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEUBase(on root: SCNNode) {
        if root.childNode(withName: "htFEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOmegaOilHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOmegaOilHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOmegaOilHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
