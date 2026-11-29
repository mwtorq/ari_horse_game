import SceneKit
import UIKit

/// Soft HT SoftCertificateDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIBBlooms(on: root)
        addJIBStems(on: root)
        addJIBLeaves(on: root)
        addJIBBees(on: root)
        addJIBDew(on: root)
        addJIBGrass(on: root)
        addJIBButterfly(on: root)
        addJIBStone(on: root)
        addJIBSoil(on: root)
        addJIBCloth(on: root)
        addJIBBase(on: root)
        addJIBShadow(on: root)
        polishSoftCertificateDryBarnMossCrestMaterials(on: root)
    }

    private static func addJIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIBStems(on root: SCNNode) {
        if root.childNode(withName: "htJIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIBBees(on root: SCNNode) {
        if root.childNode(withName: "htJIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIBDew(on root: SCNNode) {
        if root.childNode(withName: "htJIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIBStone(on root: SCNNode) {
        if root.childNode(withName: "htJIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIBBase(on root: SCNNode) {
        if root.childNode(withName: "htJIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
