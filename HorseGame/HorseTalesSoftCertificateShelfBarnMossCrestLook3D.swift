import SceneKit
import UIKit

/// Soft HT SoftCertificateShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHVBlooms(on: root)
        addJHVStems(on: root)
        addJHVLeaves(on: root)
        addJHVBees(on: root)
        addJHVDew(on: root)
        addJHVGrass(on: root)
        addJHVButterfly(on: root)
        addJHVStone(on: root)
        addJHVSoil(on: root)
        addJHVCloth(on: root)
        addJHVBase(on: root)
        addJHVShadow(on: root)
        polishSoftCertificateShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHVStems(on root: SCNNode) {
        if root.childNode(withName: "htJHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHVBees(on root: SCNNode) {
        if root.childNode(withName: "htJHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHVDew(on root: SCNNode) {
        if root.childNode(withName: "htJHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHVStone(on root: SCNNode) {
        if root.childNode(withName: "htJHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHVBase(on root: SCNNode) {
        if root.childNode(withName: "htJHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
