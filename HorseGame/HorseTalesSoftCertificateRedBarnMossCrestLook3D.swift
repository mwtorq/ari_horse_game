import SceneKit
import UIKit

/// Soft HT SoftCertificateRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHKBlooms(on: root)
        addJHKStems(on: root)
        addJHKLeaves(on: root)
        addJHKBees(on: root)
        addJHKDew(on: root)
        addJHKGrass(on: root)
        addJHKButterfly(on: root)
        addJHKStone(on: root)
        addJHKSoil(on: root)
        addJHKCloth(on: root)
        addJHKBase(on: root)
        addJHKShadow(on: root)
        polishSoftCertificateRedBarnMossCrestMaterials(on: root)
    }

    private static func addJHKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHKStems(on root: SCNNode) {
        if root.childNode(withName: "htJHKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHKBees(on root: SCNNode) {
        if root.childNode(withName: "htJHKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHKDew(on root: SCNNode) {
        if root.childNode(withName: "htJHKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHKStone(on root: SCNNode) {
        if root.childNode(withName: "htJHKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHKBase(on root: SCNNode) {
        if root.childNode(withName: "htJHKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCertificateRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
