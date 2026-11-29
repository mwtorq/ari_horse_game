import SceneKit
import UIKit

/// Soft HT SoftAwardCertificateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardCertificateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAVBlooms(on: root)
        addJAVStems(on: root)
        addJAVLeaves(on: root)
        addJAVBees(on: root)
        addJAVDew(on: root)
        addJAVGrass(on: root)
        addJAVButterfly(on: root)
        addJAVStone(on: root)
        addJAVSoil(on: root)
        addJAVCloth(on: root)
        addJAVBase(on: root)
        addJAVShadow(on: root)
        polishSoftAwardCertificateMossCrestMaterials(on: root)
    }

    private static func addJAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardCertificateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAVStems(on root: SCNNode) {
        if root.childNode(withName: "htJAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardCertificateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardCertificateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAVBees(on root: SCNNode) {
        if root.childNode(withName: "htJAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardCertificateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAVDew(on root: SCNNode) {
        if root.childNode(withName: "htJAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardCertificateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardCertificateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardCertificateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAVStone(on root: SCNNode) {
        if root.childNode(withName: "htJAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardCertificateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardCertificateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardCertificateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAVBase(on root: SCNNode) {
        if root.childNode(withName: "htJAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardCertificateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardCertificateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardCertificateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
