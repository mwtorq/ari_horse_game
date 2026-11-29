import SceneKit
import UIKit

/// Soft HT SoftCertificateLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIIBlooms(on: root)
        addJIIStems(on: root)
        addJIILeaves(on: root)
        addJIIBees(on: root)
        addJIIDew(on: root)
        addJIIGrass(on: root)
        addJIIButterfly(on: root)
        addJIIStone(on: root)
        addJIISoil(on: root)
        addJIICloth(on: root)
        addJIIBase(on: root)
        addJIIShadow(on: root)
        polishSoftCertificateLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIIStems(on root: SCNNode) {
        if root.childNode(withName: "htJIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIIBees(on root: SCNNode) {
        if root.childNode(withName: "htJIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIIDew(on root: SCNNode) {
        if root.childNode(withName: "htJIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIIStone(on root: SCNNode) {
        if root.childNode(withName: "htJIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIISoil(on root: SCNNode) {
        if root.childNode(withName: "htJIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIICloth(on root: SCNNode) {
        if root.childNode(withName: "htJIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIIBase(on root: SCNNode) {
        if root.childNode(withName: "htJIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
