import SceneKit
import UIKit

/// Soft HT SoftCertificateSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHXBlooms(on: root)
        addJHXStems(on: root)
        addJHXLeaves(on: root)
        addJHXBees(on: root)
        addJHXDew(on: root)
        addJHXGrass(on: root)
        addJHXButterfly(on: root)
        addJHXStone(on: root)
        addJHXSoil(on: root)
        addJHXCloth(on: root)
        addJHXBase(on: root)
        addJHXShadow(on: root)
        polishSoftCertificateSignBarnMossCrestMaterials(on: root)
    }

    private static func addJHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHXStems(on root: SCNNode) {
        if root.childNode(withName: "htJHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHXBees(on root: SCNNode) {
        if root.childNode(withName: "htJHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHXDew(on root: SCNNode) {
        if root.childNode(withName: "htJHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHXStone(on root: SCNNode) {
        if root.childNode(withName: "htJHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHXBase(on root: SCNNode) {
        if root.childNode(withName: "htJHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
