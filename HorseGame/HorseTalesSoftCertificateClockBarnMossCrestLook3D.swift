import SceneKit
import UIKit

/// Soft HT SoftCertificateClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHYBlooms(on: root)
        addJHYStems(on: root)
        addJHYLeaves(on: root)
        addJHYBees(on: root)
        addJHYDew(on: root)
        addJHYGrass(on: root)
        addJHYButterfly(on: root)
        addJHYStone(on: root)
        addJHYSoil(on: root)
        addJHYCloth(on: root)
        addJHYBase(on: root)
        addJHYShadow(on: root)
        polishSoftCertificateClockBarnMossCrestMaterials(on: root)
    }

    private static func addJHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHYStems(on root: SCNNode) {
        if root.childNode(withName: "htJHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHYBees(on root: SCNNode) {
        if root.childNode(withName: "htJHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHYDew(on root: SCNNode) {
        if root.childNode(withName: "htJHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHYStone(on root: SCNNode) {
        if root.childNode(withName: "htJHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHYBase(on root: SCNNode) {
        if root.childNode(withName: "htJHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
