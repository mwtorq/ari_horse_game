import SceneKit
import UIKit

/// Soft HT SoftCertificateLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHRBlooms(on: root)
        addJHRStems(on: root)
        addJHRLeaves(on: root)
        addJHRBees(on: root)
        addJHRDew(on: root)
        addJHRGrass(on: root)
        addJHRButterfly(on: root)
        addJHRStone(on: root)
        addJHRSoil(on: root)
        addJHRCloth(on: root)
        addJHRBase(on: root)
        addJHRShadow(on: root)
        polishSoftCertificateLabelMossCrestMaterials(on: root)
    }

    private static func addJHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHRStems(on root: SCNNode) {
        if root.childNode(withName: "htJHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHRBees(on root: SCNNode) {
        if root.childNode(withName: "htJHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHRDew(on root: SCNNode) {
        if root.childNode(withName: "htJHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHRStone(on root: SCNNode) {
        if root.childNode(withName: "htJHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHRBase(on root: SCNNode) {
        if root.childNode(withName: "htJHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
