import SceneKit
import UIKit

/// Soft HT SoftCrimpSleeveAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrimpSleeveAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENUBlooms(on: root)
        addENUStems(on: root)
        addENULeaves(on: root)
        addENUBees(on: root)
        addENUDew(on: root)
        addENUGrass(on: root)
        addENUButterfly(on: root)
        addENUStone(on: root)
        addENUSoil(on: root)
        addENUCloth(on: root)
        addENUBase(on: root)
        addENUShadow(on: root)
        polishSoftCrimpSleeveAirMossCrestMaterials(on: root)
    }

    private static func addENUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrimpSleeveAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENUStems(on root: SCNNode) {
        if root.childNode(withName: "htENUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrimpSleeveAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENULeaves(on root: SCNNode) {
        if root.childNode(withName: "htENULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrimpSleeveAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENUBees(on root: SCNNode) {
        if root.childNode(withName: "htENUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrimpSleeveAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENUDew(on root: SCNNode) {
        if root.childNode(withName: "htENUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrimpSleeveAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENUGrass(on root: SCNNode) {
        if root.childNode(withName: "htENUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrimpSleeveAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrimpSleeveAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENUStone(on root: SCNNode) {
        if root.childNode(withName: "htENUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrimpSleeveAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENUSoil(on root: SCNNode) {
        if root.childNode(withName: "htENUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrimpSleeveAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENUCloth(on root: SCNNode) {
        if root.childNode(withName: "htENUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrimpSleeveAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENUBase(on root: SCNNode) {
        if root.childNode(withName: "htENUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrimpSleeveAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENUShadow(on root: SCNNode) {
        if root.childNode(withName: "htENUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrimpSleeveAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrimpSleeveAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
