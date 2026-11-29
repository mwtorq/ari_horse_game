import SceneKit
import UIKit

/// Soft HT SoftCertificateFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHUBlooms(on: root)
        addJHUStems(on: root)
        addJHULeaves(on: root)
        addJHUBees(on: root)
        addJHUDew(on: root)
        addJHUGrass(on: root)
        addJHUButterfly(on: root)
        addJHUStone(on: root)
        addJHUSoil(on: root)
        addJHUCloth(on: root)
        addJHUBase(on: root)
        addJHUShadow(on: root)
        polishSoftCertificateFitBarnMossCrestMaterials(on: root)
    }

    private static func addJHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHUStems(on root: SCNNode) {
        if root.childNode(withName: "htJHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHUBees(on root: SCNNode) {
        if root.childNode(withName: "htJHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHUDew(on root: SCNNode) {
        if root.childNode(withName: "htJHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHUStone(on root: SCNNode) {
        if root.childNode(withName: "htJHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHUBase(on root: SCNNode) {
        if root.childNode(withName: "htJHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
