import SceneKit
import UIKit

/// Soft HT SoftCertificateSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHQBlooms(on: root)
        addJHQStems(on: root)
        addJHQLeaves(on: root)
        addJHQBees(on: root)
        addJHQDew(on: root)
        addJHQGrass(on: root)
        addJHQButterfly(on: root)
        addJHQStone(on: root)
        addJHQSoil(on: root)
        addJHQCloth(on: root)
        addJHQBase(on: root)
        addJHQShadow(on: root)
        polishSoftCertificateSprayMossCrestMaterials(on: root)
    }

    private static func addJHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHQStems(on root: SCNNode) {
        if root.childNode(withName: "htJHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHQBees(on root: SCNNode) {
        if root.childNode(withName: "htJHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHQDew(on root: SCNNode) {
        if root.childNode(withName: "htJHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHQStone(on root: SCNNode) {
        if root.childNode(withName: "htJHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHQBase(on root: SCNNode) {
        if root.childNode(withName: "htJHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
