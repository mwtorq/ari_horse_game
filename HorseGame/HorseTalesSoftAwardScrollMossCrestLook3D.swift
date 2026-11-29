import SceneKit
import UIKit

/// Soft HT SoftAwardScrollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardScrollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAUBlooms(on: root)
        addJAUStems(on: root)
        addJAULeaves(on: root)
        addJAUBees(on: root)
        addJAUDew(on: root)
        addJAUGrass(on: root)
        addJAUButterfly(on: root)
        addJAUStone(on: root)
        addJAUSoil(on: root)
        addJAUCloth(on: root)
        addJAUBase(on: root)
        addJAUShadow(on: root)
        polishSoftAwardScrollMossCrestMaterials(on: root)
    }

    private static func addJAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardScrollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAUStems(on root: SCNNode) {
        if root.childNode(withName: "htJAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardScrollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardScrollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAUBees(on root: SCNNode) {
        if root.childNode(withName: "htJAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardScrollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAUDew(on root: SCNNode) {
        if root.childNode(withName: "htJAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardScrollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardScrollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardScrollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAUStone(on root: SCNNode) {
        if root.childNode(withName: "htJAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardScrollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardScrollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardScrollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAUBase(on root: SCNNode) {
        if root.childNode(withName: "htJAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardScrollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAwardScrollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardScrollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
