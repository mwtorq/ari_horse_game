import SceneKit
import UIKit

/// Soft HT SoftBushingAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBushingAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMUBlooms(on: root)
        addEMUStems(on: root)
        addEMULeaves(on: root)
        addEMUBees(on: root)
        addEMUDew(on: root)
        addEMUGrass(on: root)
        addEMUButterfly(on: root)
        addEMUStone(on: root)
        addEMUSoil(on: root)
        addEMUCloth(on: root)
        addEMUBase(on: root)
        addEMUShadow(on: root)
        polishSoftBushingAirMossCrestMaterials(on: root)
    }

    private static func addEMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBushingAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMUStems(on root: SCNNode) {
        if root.childNode(withName: "htEMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBushingAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBushingAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMUBees(on root: SCNNode) {
        if root.childNode(withName: "htEMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBushingAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMUDew(on root: SCNNode) {
        if root.childNode(withName: "htEMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBushingAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBushingAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBushingAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMUStone(on root: SCNNode) {
        if root.childNode(withName: "htEMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBushingAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBushingAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBushingAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMUBase(on root: SCNNode) {
        if root.childNode(withName: "htEMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBushingAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBushingAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBushingAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
