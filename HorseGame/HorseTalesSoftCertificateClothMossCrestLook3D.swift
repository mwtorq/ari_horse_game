import SceneKit
import UIKit

/// Soft HT SoftCertificateClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHPBlooms(on: root)
        addJHPStems(on: root)
        addJHPLeaves(on: root)
        addJHPBees(on: root)
        addJHPDew(on: root)
        addJHPGrass(on: root)
        addJHPButterfly(on: root)
        addJHPStone(on: root)
        addJHPSoil(on: root)
        addJHPCloth(on: root)
        addJHPBase(on: root)
        addJHPShadow(on: root)
        polishSoftCertificateClothMossCrestMaterials(on: root)
    }

    private static func addJHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHPStems(on root: SCNNode) {
        if root.childNode(withName: "htJHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHPBees(on root: SCNNode) {
        if root.childNode(withName: "htJHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHPDew(on root: SCNNode) {
        if root.childNode(withName: "htJHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHPStone(on root: SCNNode) {
        if root.childNode(withName: "htJHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHPBase(on root: SCNNode) {
        if root.childNode(withName: "htJHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
