import SceneKit
import UIKit

/// Soft HT SoftCertificateSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHTBlooms(on: root)
        addJHTStems(on: root)
        addJHTLeaves(on: root)
        addJHTBees(on: root)
        addJHTDew(on: root)
        addJHTGrass(on: root)
        addJHTButterfly(on: root)
        addJHTStone(on: root)
        addJHTSoil(on: root)
        addJHTCloth(on: root)
        addJHTBase(on: root)
        addJHTShadow(on: root)
        polishSoftCertificateSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHTStems(on root: SCNNode) {
        if root.childNode(withName: "htJHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHTBees(on root: SCNNode) {
        if root.childNode(withName: "htJHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHTDew(on root: SCNNode) {
        if root.childNode(withName: "htJHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHTStone(on root: SCNNode) {
        if root.childNode(withName: "htJHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHTBase(on root: SCNNode) {
        if root.childNode(withName: "htJHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
