import SceneKit
import UIKit

/// Soft HT SoftCertificateGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHGBlooms(on: root)
        addJHGStems(on: root)
        addJHGLeaves(on: root)
        addJHGBees(on: root)
        addJHGDew(on: root)
        addJHGGrass(on: root)
        addJHGButterfly(on: root)
        addJHGStone(on: root)
        addJHGSoil(on: root)
        addJHGCloth(on: root)
        addJHGBase(on: root)
        addJHGShadow(on: root)
        polishSoftCertificateGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHGStems(on root: SCNNode) {
        if root.childNode(withName: "htJHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHGBees(on root: SCNNode) {
        if root.childNode(withName: "htJHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHGDew(on root: SCNNode) {
        if root.childNode(withName: "htJHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHGStone(on root: SCNNode) {
        if root.childNode(withName: "htJHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHGBase(on root: SCNNode) {
        if root.childNode(withName: "htJHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
