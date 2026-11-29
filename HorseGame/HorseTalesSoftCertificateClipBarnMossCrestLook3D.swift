import SceneKit
import UIKit

/// Soft HT SoftCertificateClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIHBlooms(on: root)
        addJIHStems(on: root)
        addJIHLeaves(on: root)
        addJIHBees(on: root)
        addJIHDew(on: root)
        addJIHGrass(on: root)
        addJIHButterfly(on: root)
        addJIHStone(on: root)
        addJIHSoil(on: root)
        addJIHCloth(on: root)
        addJIHBase(on: root)
        addJIHShadow(on: root)
        polishSoftCertificateClipBarnMossCrestMaterials(on: root)
    }

    private static func addJIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIHStems(on root: SCNNode) {
        if root.childNode(withName: "htJIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIHBees(on root: SCNNode) {
        if root.childNode(withName: "htJIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIHDew(on root: SCNNode) {
        if root.childNode(withName: "htJIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIHStone(on root: SCNNode) {
        if root.childNode(withName: "htJIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIHBase(on root: SCNNode) {
        if root.childNode(withName: "htJIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
