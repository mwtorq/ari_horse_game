import SceneKit
import UIKit

/// Soft HT SoftCertificateSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHHBlooms(on: root)
        addJHHStems(on: root)
        addJHHLeaves(on: root)
        addJHHBees(on: root)
        addJHHDew(on: root)
        addJHHGrass(on: root)
        addJHHButterfly(on: root)
        addJHHStone(on: root)
        addJHHSoil(on: root)
        addJHHCloth(on: root)
        addJHHBase(on: root)
        addJHHShadow(on: root)
        polishSoftCertificateSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHHStems(on root: SCNNode) {
        if root.childNode(withName: "htJHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHHBees(on root: SCNNode) {
        if root.childNode(withName: "htJHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHHDew(on root: SCNNode) {
        if root.childNode(withName: "htJHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHHStone(on root: SCNNode) {
        if root.childNode(withName: "htJHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHHBase(on root: SCNNode) {
        if root.childNode(withName: "htJHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
