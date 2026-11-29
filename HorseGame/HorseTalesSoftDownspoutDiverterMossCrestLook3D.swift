import SceneKit
import UIKit

/// Soft HT SoftDownspoutDiverterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDownspoutDiverterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNUBlooms(on: root)
        addDNUStems(on: root)
        addDNULeaves(on: root)
        addDNUBees(on: root)
        addDNUDew(on: root)
        addDNUGrass(on: root)
        addDNUButterfly(on: root)
        addDNUStone(on: root)
        addDNUSoil(on: root)
        addDNUCloth(on: root)
        addDNUBase(on: root)
        addDNUShadow(on: root)
        polishSoftDownspoutDiverterMossCrestMaterials(on: root)
    }

    private static func addDNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDownspoutDiverterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNUStems(on root: SCNNode) {
        if root.childNode(withName: "htDNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDownspoutDiverterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDownspoutDiverterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNUBees(on root: SCNNode) {
        if root.childNode(withName: "htDNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDownspoutDiverterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNUDew(on root: SCNNode) {
        if root.childNode(withName: "htDNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDownspoutDiverterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDownspoutDiverterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDownspoutDiverterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNUStone(on root: SCNNode) {
        if root.childNode(withName: "htDNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDownspoutDiverterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDownspoutDiverterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDownspoutDiverterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNUBase(on root: SCNNode) {
        if root.childNode(withName: "htDNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDownspoutDiverterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDownspoutDiverterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDownspoutDiverterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
