import SceneKit
import UIKit

/// Soft HT SoftCertificateInkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateInkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIEBlooms(on: root)
        addJIEStems(on: root)
        addJIELeaves(on: root)
        addJIEBees(on: root)
        addJIEDew(on: root)
        addJIEGrass(on: root)
        addJIEButterfly(on: root)
        addJIEStone(on: root)
        addJIESoil(on: root)
        addJIECloth(on: root)
        addJIEBase(on: root)
        addJIEShadow(on: root)
        polishSoftCertificateInkBarnMossCrestMaterials(on: root)
    }

    private static func addJIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateInkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIEStems(on root: SCNNode) {
        if root.childNode(withName: "htJIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateInkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateInkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIEBees(on root: SCNNode) {
        if root.childNode(withName: "htJIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateInkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIEDew(on root: SCNNode) {
        if root.childNode(withName: "htJIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateInkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateInkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateInkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIEStone(on root: SCNNode) {
        if root.childNode(withName: "htJIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateInkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIESoil(on root: SCNNode) {
        if root.childNode(withName: "htJIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateInkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIECloth(on root: SCNNode) {
        if root.childNode(withName: "htJIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateInkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIEBase(on root: SCNNode) {
        if root.childNode(withName: "htJIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateInkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateInkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateInkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
