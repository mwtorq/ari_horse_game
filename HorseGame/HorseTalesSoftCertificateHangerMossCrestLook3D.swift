import SceneKit
import UIKit

/// Soft HT SoftCertificateHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHZBlooms(on: root)
        addJHZStems(on: root)
        addJHZLeaves(on: root)
        addJHZBees(on: root)
        addJHZDew(on: root)
        addJHZGrass(on: root)
        addJHZButterfly(on: root)
        addJHZStone(on: root)
        addJHZSoil(on: root)
        addJHZCloth(on: root)
        addJHZBase(on: root)
        addJHZShadow(on: root)
        polishSoftCertificateHangerMossCrestMaterials(on: root)
    }

    private static func addJHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHZStems(on root: SCNNode) {
        if root.childNode(withName: "htJHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHZBees(on root: SCNNode) {
        if root.childNode(withName: "htJHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHZDew(on root: SCNNode) {
        if root.childNode(withName: "htJHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHZStone(on root: SCNNode) {
        if root.childNode(withName: "htJHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHZBase(on root: SCNNode) {
        if root.childNode(withName: "htJHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificateHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
